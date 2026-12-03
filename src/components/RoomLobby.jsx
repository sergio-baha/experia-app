import React from 'react'
import { useStore, nav, doLogout, switchCourse, isBaseCourse, closeRoomLobby, markRoomChosen } from '../store/store.jsx'
import { supabase } from '../lib/supabaseClient.js'
import { GUIDED_MAX_AGE_HOURS, fetchJoinedCourses, findActiveSessionByCode, savePendingCode } from '../lib/liveClient.js'
import { useMobile, LogoImg } from './ui.jsx'

// =============================================
// Sala de entrada (dic 2026). La ve al ingresar el estudiante con algún curso
// de temática (semana de capacitación): arriba, la casilla del CÓDIGO de la
// clase en vivo; abajo, solo los cursos de temática en los que ya estuvo en una
// clase en vivo (para repasar). Los que aún esperan su primera clase NO se
// listan: se entra a ellos con el código. Los cursos sin temática (DCE, GENIA…)
// tampoco salen aquí; se llega a ellos desde el selector de la cabecera.
//
// Con el código: se busca la clase activa, se lleva al estudiante a la sala de
// ese curso y se deja el código pendiente (savePendingCode); el aviso de la
// clase (GuidedSessionBanner) lo usa y entra solo. El servidor valida todo de
// nuevo al unirse (join_live_session_by_code).
// =============================================

const THEME_ICON = { detective: '🕵️', 'escape-room': '🔐', lab: '🧪', 'time-travel': '⏳' }
const CHECK_LIVE_MS = 15000

const RoomLobby = () => {
  const courses     = useStore(s => s.courses);
  const userCourses = useStore(s => s.userCourses);
  const user        = useStore(s => s.user);
  const currentId   = useStore(s => s.enrolledCourseId);
  const canGoBack   = useStore(s => s.roomLobbyOpen);
  const isMobile    = useMobile();
  const [progress, setProgress] = React.useState({});
  const [liveIds, setLiveIds]   = React.useState(new Set());
  const [joined, setJoined]     = React.useState(null); // Set de cursos con clase ya vista; null = cargando
  const [entering, setEntering] = React.useState(null);
  const [err, setErr]           = React.useState('');
  const [code, setCode]         = React.useState('');
  const [codeErr, setCodeErr]   = React.useState('');

  const activeIds = React.useMemo(() => new Set((userCourses || [])
    .filter(uc => uc.user_id === user?.id && uc.is_active).map(uc => uc.course_id)), [userCourses, user?.id]);
  const themed = React.useMemo(() =>
    (courses || []).filter(c => isBaseCourse(c) && c.theme && activeIds.has(c.id)), [courses, activeIds]);
  const themedIds = themed.map(r => r.id).join();

  React.useEffect(() => {
    if (!themedIds) { setJoined(new Set()); return; }
    let alive = true;
    fetchJoinedCourses(themedIds.split(','))
      .then(set => { if (alive) setJoined(set); })
      .catch(() => { if (alive) setJoined(new Set()); });
    return () => { alive = false; };
  }, [themedIds]);

  const rooms = React.useMemo(() => joined ? themed.filter(c => joined.has(c.id)) : [], [themed, joined]);
  const roomIds = rooms.map(r => r.id).join();

  React.useEffect(() => {
    if (!user?.id || !roomIds) return;
    let alive = true;
    const ids = roomIds.split(',');
    supabase.from('course_progress').select('course_id,completed').eq('user_id', user.id).in('course_id', ids)
      .then(({ data }) => {
        if (alive) setProgress(Object.fromEntries((data || []).map(p => [p.course_id, (p.completed || []).length])));
      });

    // La clase vive en la copia del colegio cuando existe: se busca en ambas.
    const checkLive = async () => {
      let toBase = Object.fromEntries(ids.map(id => [id, id]));
      if (user.institution_id) {
        const { data: forks } = await supabase.from('courses').select('id,parent_course_id')
          .in('parent_course_id', ids).eq('institution_id', user.institution_id).eq('is_active', true);
        (forks || []).forEach(f => { toBase[f.id] = f.parent_course_id; });
      }
      const since = new Date(Date.now() - GUIDED_MAX_AGE_HOURS * 3600 * 1000).toISOString();
      const { data: sessions } = await supabase.from('live_sessions').select('course_id')
        .in('course_id', Object.keys(toBase)).neq('status', 'ended').gte('created_at', since);
      if (alive) setLiveIds(new Set((sessions || []).map(s => toBase[s.course_id])));
    };
    checkLive().catch(() => {});
    const timer = setInterval(() => checkLive().catch(() => {}), CHECK_LIVE_MS);
    return () => { alive = false; clearInterval(timer); };
  }, [user?.id, user?.institution_id, roomIds]);

  const ordered = [...rooms].sort((a, b) =>
    (liveIds.has(b.id) - liveIds.has(a.id)) || ((b.id === currentId) - (a.id === currentId)));

  const goTo = async (courseId) => {
    if (courseId !== currentId) await switchCourse(courseId);
    markRoomChosen();
    nav('map');
  };

  const enter = async (room) => {
    if (entering) return;
    setEntering(room.id); setErr('');
    try { await goTo(room.id); }
    catch (e) { setErr('No se pudo entrar a esa sala. Inténtalo de nuevo.'); setEntering(null); }
  };

  const enterWithCode = async (e) => {
    e?.preventDefault();
    if (entering) return;
    const clean = code.replace(/\D/g, '');
    if (clean.length < 4) { setCodeErr('Escribe el código completo que te dio tu profesor.'); return; }
    setEntering('code'); setCodeErr('');
    try {
      const sess = await findActiveSessionByCode(clean);
      if (!sess) throw new Error('Ese código no corresponde a ninguna clase activa. Revísalo con tu profesor.');
      const course = (courses || []).find(c => c.id === sess.course_id);
      const baseId = course ? (course.parent_course_id || course.id) : null;
      if (!baseId || !activeIds.has(baseId)) throw new Error('Ese código es de una clase de un curso al que no tienes acceso. Revísalo con tu profesor.');
      // La clase debe ser de la versión del curso de TU colegio (o de la ruta
      // base si tu colegio no tiene una); si no, el servidor la rechazaría.
      const myFork = (courses || []).find(c => c.parent_course_id === baseId && c.is_active
        && !c.is_template && c.institution_id && c.institution_id === user?.institution_id);
      if (sess.course_id !== (myFork?.id || baseId)) throw new Error('Ese código es de una clase de otro colegio. Revísalo con tu profesor.');
      savePendingCode(clean);
      await goTo(baseId);
    } catch (e2) {
      setCodeErr(e2.message || 'No se pudo entrar a la clase. Inténtalo de nuevo.');
      setEntering(null);
    }
  };

  const firstName = (user?.name || '').split(' ')[0];

  return (
    // Alto fijo, no minHeight: html/body/#root tienen overflow:hidden, así que este
    // contenedor es el único que puede hacer scroll y no debe crecer con la lista.
    <div style={{ height: '100%', boxSizing: 'border-box', background: 'var(--bg)', overflowY: 'auto', padding: isMobile ? '24px 16px' : '48px 24px' }}>
      <div style={{ maxWidth: 720, margin: '0 auto' }}>
        {/* Esta pantalla no tiene menú lateral: sin esto no habría cómo salir. */}
        <div style={{ display: 'flex', justifyContent: 'flex-end', marginBottom: 8 }}>
          <button onClick={doLogout}
            style={{ minHeight: 40, padding: '8px 14px', borderRadius: 10, border: '1.5px solid var(--border)', background: 'var(--white)', cursor: 'pointer', fontFamily: 'var(--font)', fontSize: 13, fontWeight: 700, color: 'var(--muted)' }}>
            Cerrar sesión
          </button>
        </div>
        <div style={{ textAlign: 'center', marginBottom: isMobile ? 20 : 28 }}>
          <div style={{ display: 'flex', justifyContent: 'center', marginBottom: 14 }}><LogoImg h={32} /></div>
          <h1 style={{ fontSize: isMobile ? 23 : 30, fontWeight: 800, color: 'var(--dark)', margin: '0 0 8px' }}>
            {firstName ? `¡Hola, ${firstName}!` : '¡Hola!'}
          </h1>
          <p style={{ fontSize: 14.5, color: 'var(--muted)', margin: 0, lineHeight: 1.5 }}>
            Escribe el código que proyecta tu profesor para entrar a la clase en vivo.
          </p>
        </div>

        {/* Código de la clase en vivo */}
        <form onSubmit={enterWithCode}
          style={{ padding: isMobile ? 16 : '20px 24px', borderRadius: 18, background: 'var(--white)', border: '2px solid var(--orange)', boxShadow: 'var(--sh-sm, none)', marginBottom: 28 }}>
          <label htmlFor="lobby-code" style={{ display: 'block', fontSize: 13, fontWeight: 800, color: 'var(--dark)', marginBottom: 10 }}>
            🎮 Código de la clase en vivo
          </label>
          <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
            <input id="lobby-code" value={code} inputMode="numeric" autoComplete="off" autoFocus placeholder="Ej: 482913"
              onChange={e => { setCode(e.target.value.replace(/\D/g, '').slice(0, 6)); setCodeErr(''); }}
              style={{ flex: '1 1 180px', minHeight: 52, padding: '10px 16px', borderRadius: 12, border: '1.5px solid var(--border)',
                fontFamily: 'var(--font)', fontSize: 24, fontWeight: 800, letterSpacing: 6, textAlign: 'center', background: 'var(--white)', color: 'var(--dark)' }} />
            <button type="submit" disabled={!!entering || code.length < 4}
              style={{ flex: '0 0 auto', minHeight: 52, padding: '10px 22px', borderRadius: 12, border: 'none', cursor: entering ? 'wait' : 'pointer',
                fontFamily: 'var(--font)', fontSize: 15, fontWeight: 800, color: '#fff', background: 'var(--gradient)',
                opacity: code.length < 4 ? .55 : 1 }}>
              {entering === 'code' ? 'Entrando…' : 'Entrar a la clase →'}
            </button>
          </div>
          {codeErr && <p role="alert" style={{ fontSize: 13, fontWeight: 600, color: 'var(--error)', margin: '10px 0 0' }}>{codeErr}</p>}
        </form>

        <h2 style={{ fontSize: 15, fontWeight: 800, color: 'var(--dark)', margin: '0 0 6px' }}>Mis cursos</h2>
        <p style={{ fontSize: 13, color: 'var(--muted)', margin: '0 0 12px', lineHeight: 1.5 }}>
          Los cursos en los que ya estuviste en una clase en vivo. Entra para repasar.
        </p>

        {err && <p role="alert" style={{ fontSize: 13, fontWeight: 600, color: 'var(--error)', margin: '0 0 12px' }}>{err}</p>}

        {joined === null && <p style={{ fontSize: 13, color: 'var(--muted)' }}>Cargando…</p>}
        {joined !== null && rooms.length === 0 && (
          <div style={{ padding: '18px 20px', borderRadius: 14, border: '1.5px dashed var(--border)', fontSize: 13.5, color: 'var(--muted)', lineHeight: 1.5, textAlign: 'center' }}>
            Aún no has estado en ninguna clase en vivo. Cuando entres a tu primera clase con el código, tu curso aparecerá aquí.
          </div>
        )}

        <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          {ordered.map(room => {
            const isLive = liveIds.has(room.id);
            const isCurrent = room.id === currentId;
            const done = progress[room.id] || 0;
            return (
              <button key={room.id} onClick={() => enter(room)} disabled={!!entering}
                style={{ display: 'flex', alignItems: 'center', gap: 14, width: '100%', minHeight: 84, padding: isMobile ? 14 : '16px 20px',
                  borderRadius: 16, textAlign: 'left', fontFamily: 'var(--font)', cursor: entering ? 'wait' : 'pointer',
                  background: 'var(--white)', boxShadow: 'var(--sh-sm, none)',
                  border: `2px solid ${isLive ? 'var(--error)' : isCurrent ? 'var(--orange)' : 'var(--border)'}`,
                  opacity: entering && entering !== room.id ? .55 : 1, transition: 'border-color .15s, transform .15s' }}>
                <span aria-hidden="true" style={{ flexShrink: 0, width: 52, height: 52, borderRadius: 14, fontSize: 26,
                  display: 'flex', alignItems: 'center', justifyContent: 'center', background: 'var(--bg-alt)' }}>
                  {THEME_ICON[room.theme] || '📘'}
                </span>
                <span style={{ flex: 1, minWidth: 0 }}>
                  {isLive && (
                    <span style={{ display: 'inline-block', fontSize: 11, fontWeight: 800, color: '#fff', background: '#B91C1C', padding: '2px 8px', borderRadius: 20, marginBottom: 4 }}>
                      🔴 Clase en vivo ahora
                    </span>
                  )}
                  <span style={{ display: 'block', fontSize: isMobile ? 15 : 16.5, fontWeight: 800, color: 'var(--dark)', lineHeight: 1.3 }}>{room.name}</span>
                  <span style={{ display: 'block', fontSize: 12.5, color: 'var(--muted)', marginTop: 3 }}>
                    {isCurrent ? 'Aquí quedaste la última vez · ' : ''}
                    {done > 0 ? `${done} ${done === 1 ? 'módulo completado' : 'módulos completados'}` : 'Sin módulos completados'}
                  </span>
                </span>
                <span style={{ flexShrink: 0, fontSize: 13, fontWeight: 800, color: 'var(--orange)' }}>
                  {entering === room.id ? 'Entrando…' : 'Entrar →'}
                </span>
              </button>
            );
          })}
        </div>

        {/* Salida sin código: sin esto, quien no tiene clase ahora y aún no
            tiene cursos vistos quedaría atrapado aquí (esta pantalla no tiene menú). */}
        <div style={{ textAlign: 'center', marginTop: 18 }}>
          <button onClick={canGoBack ? closeRoomLobby : () => { markRoomChosen(); nav('map'); }}
            style={{ minHeight: 40, padding: '8px 14px', border: 'none', background: 'none', cursor: 'pointer', fontFamily: 'var(--font)', fontSize: 13.5, fontWeight: 700, color: 'var(--muted)' }}>
            {canGoBack ? '← Volver sin cambiar de sala' : 'Continuar sin clase en vivo →'}
          </button>
        </div>
      </div>
    </div>
  );
};

export default RoomLobby;
