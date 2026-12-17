import React from 'react'
import { createPortal } from 'react-dom'
import { useStore, canHostPrepostCourse } from '../store/store.jsx'
import { Btn, Modal, useMobile, LogoImg } from '../components/ui.jsx'
import PrePostReport from '../components/PrePostReport.jsx'
import {
  createSession, listSessions, listTutorNames, loadSessionData, updateSession, deleteParticipant, deleteSession,
  buildGroupReports, groupSummary, questionStats, prepostUrl, qrSrc, PHASES,
} from '../lib/prepost.js'

// =============================================
// Capacitación CEINFES (0097) — panel del tutor (page 'prepost-host').
// Un "grupo" = una capacitación presencial: el tutor lo crea, proyecta el QR de
// la prueba de ENTRADA al empezar, abre la de SALIDA al terminar y saca el
// informe en PDF con el avance de cada asistente. Cada asistente descarga el
// suyo al terminar la prueba de salida; no se envía nada por correo. Los asistentes no tienen
// cuenta (PrePostPlay.jsx).
// Una supervisora (prepost_supervisors, 0102) ve también los grupos de los
// tutores que supervisa, en solo lectura: avance, detalle e informe PDF.
// =============================================

const PRINT_CSS = `
  @media print {
    body * { visibility: hidden !important; }
    #prepost-print, #prepost-print * { visibility: visible !important; }
    #prepost-print { position: absolute; left: 0; top: 0; width: 100%; padding: 0 22px;
      -webkit-print-color-adjust: exact !important; print-color-adjust: exact !important; }
    .pp-page { break-before: page; page-break-before: always; }
    .no-print { display: none !important; }
  }
`
const fmtDate = (d) => (d ? new Date(d).toLocaleString('es-CO', { dateStyle: 'medium', timeStyle: 'short' }) : '')
const card = { background: 'var(--white)', borderRadius: 16, border: '1px solid var(--border)', padding: 18 }
const lbl = { fontSize: 11, fontWeight: 700, color: 'var(--muted)', textTransform: 'uppercase', letterSpacing: 1, display: 'block', marginBottom: 6 }
const inp = { padding: '10px 12px', borderRadius: 10, border: '1.5px solid var(--border)', fontFamily: 'var(--font)', fontSize: 14, outline: 'none', width: '100%', boxSizing: 'border-box', background: 'var(--white)', color: 'var(--dark)' }

// Selector de curso como lista (no <select>): los nombres son largos y el
// desplegable nativo los cortaba. Con muchos cursos trae buscador y scroll.
const norm = (s) => (s || '').normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase()
const CoursePicker = ({ courses, value, onChange }) => {
  const [q, setQ] = React.useState('')
  const list = q.trim() ? courses.filter(c => norm(c.name).includes(norm(q.trim()))) : courses
  return (
    <div>
      {courses.length > 5 && (
        <input value={q} onChange={e => setQ(e.target.value)} placeholder="🔎 Buscar curso…" style={{ ...inp, marginBottom: 8 }} />
      )}
      <div role="radiogroup" style={{ maxHeight: 260, overflowY: 'auto', display: 'flex', flexDirection: 'column', gap: 6, paddingRight: 2 }}>
        {list.length === 0 && <div style={{ fontSize: 13, color: 'var(--muted)', padding: 8 }}>Ningún curso coincide.</div>}
        {list.map(c => {
          const on = c.id === value
          return (
            <button key={c.id} type="button" role="radio" aria-checked={on} onClick={() => onChange(c.id)}
              style={{ textAlign: 'left', padding: '10px 12px', borderRadius: 10, cursor: 'pointer', fontFamily: 'var(--font)', fontSize: 14, lineHeight: 1.35,
                border: on ? '1.5px solid var(--purple)' : '1.5px solid var(--border)', background: on ? 'var(--purple-light, rgba(124,58,237,.08))' : 'var(--white)',
                color: 'var(--dark)', fontWeight: on ? 700 : 500, display: 'flex', gap: 10, alignItems: 'flex-start', flexShrink: 0 }}>
              <span aria-hidden style={{ width: 16, height: 16, borderRadius: '50%', flexShrink: 0, marginTop: 2, boxSizing: 'border-box',
                border: on ? '5px solid var(--purple)' : '1.5px solid var(--border)' }} />
              <span style={{ whiteSpace: 'normal', overflowWrap: 'anywhere' }}>{c.name}</span>
            </button>
          )
        })}
      </div>
    </div>
  )
}

// Cursos que esta persona puede dirigir: el admin, todos; el tutor, los asignados.
const usePrepostCourses = () => {
  const courses = useStore(s => s.courses || [])
  const userCourses = useStore(s => s.userCourses || [])
  const user = useStore(s => s.user)
  return React.useMemo(() => courses.filter(c => canHostPrepostCourse({ user, userCourses }, c)), [courses, userCourses, user])
}

// ── Lista de grupos + crear ──
const SessionList = ({ onOpen }) => {
  const courses = usePrepostCourses()
  const allCourses = useStore(s => s.courses || [])
  const user = useStore(s => s.user)
  const [sessions, setSessions] = React.useState(null)
  const [tutors, setTutors] = React.useState({})
  const [err, setErr] = React.useState('')
  const [showNew, setShowNew] = React.useState(false)
  const [courseId, setCourseId] = React.useState('')
  const [title, setTitle] = React.useState('')
  const [creating, setCreating] = React.useState(false)

  React.useEffect(() => {
    listSessions().then(setSessions).catch(e => {
      setSessions([])
      setErr(/prepost_sessions/.test(e?.message || '') ? 'Falta aplicar la migración 0097 en Supabase.' : 'No se pudieron cargar los grupos.')
    })
    listTutorNames().then(setTutors)
  }, [])
  React.useEffect(() => { if (!courseId && courses.length) setCourseId(courses[0].id) }, [courses, courseId])

  const create = async () => {
    setCreating(true); setErr('')
    try {
      const s = await createSession(courseId, title.trim())
      setShowNew(false); setTitle('')
      onOpen(s.id)
    } catch (e) { setErr(e?.message || 'No se pudo crear el grupo') }
    setCreating(false)
  }
  const courseName = (id) => allCourses.find(c => c.id === id)?.name || 'Curso'

  return (
    <div>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', gap: 12, flexWrap: 'wrap', marginBottom: 18 }}>
        <div>
          <h2 style={{ fontSize: 22, fontWeight: 800, color: 'var(--dark)', marginBottom: 4 }}>📋 Capacitación CEINFES</h2>
          <p style={{ fontSize: 13, color: 'var(--muted)', maxWidth: 560, lineHeight: 1.5 }}>
            Crea un grupo por capacitación. Proyecta el QR de la prueba de entrada al empezar y el de salida al terminar:
            los asistentes responden desde su celular, sin cuenta. Al final, genera el informe con el avance de cada uno.
          </p>
        </div>
        <Btn variant="gradient" disabled={!courses.length} onClick={() => setShowNew(true)}>＋ Nuevo grupo</Btn>
      </div>
      {!courses.length && (
        <div style={{ ...card, background: '#FEF3C7', borderColor: '#FDE68A', color: '#92400E', fontSize: 13, marginBottom: 14 }}>
          No tienes asignado ningún curso de Capacitación CEINFES. Un administrador te lo asigna en Admin → Usuarios → Cursos.
        </div>
      )}
      {err && <div style={{ color: 'var(--error)', fontSize: 13, marginBottom: 12 }}>⚠️ {err}</div>}

      <Modal open={showNew} onClose={() => setShowNew(false)} title="Nuevo grupo de capacitación" width={560}>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 14 }}>
          <div>
            <label style={lbl}>Curso</label>
            <CoursePicker courses={courses} value={courseId} onChange={setCourseId} />
          </div>
          <div>
            <label style={lbl}>Nombre del grupo</label>
            <input value={title} onChange={e => setTitle(e.target.value)} placeholder="Ej: Colegio San José — 9 de diciembre" style={inp} autoFocus />
            <p style={{ fontSize: 11, color: 'var(--muted)', marginTop: 4 }}>Sale en la prueba que ven los asistentes y en el informe.</p>
          </div>
          {err && <div style={{ color: 'var(--error)', fontSize: 13 }}>⚠️ {err}</div>}
          <div style={{ display: 'flex', gap: 10, justifyContent: 'flex-end' }}>
            <Btn variant="secondary" onClick={() => setShowNew(false)}>Cancelar</Btn>
            <Btn variant="gradient" disabled={creating || !courseId || title.trim().length < 3} onClick={create}>{creating ? '⏳ Creando…' : 'Crear grupo'}</Btn>
          </div>
        </div>
      </Modal>

      {sessions === null ? <div style={{ color: 'var(--muted)' }}>Cargando…</div>
        : sessions.length === 0 ? <div style={{ ...card, textAlign: 'center', color: 'var(--muted)' }}>Aún no tienes grupos.</div>
        : (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
            {sessions.map(s => (
              <button key={s.id} onClick={() => onOpen(s.id)}
                style={{ ...card, display: 'flex', alignItems: 'center', gap: 14, textAlign: 'left', cursor: 'pointer', fontFamily: 'var(--font)', width: '100%' }}>
                <div style={{ flex: 1, minWidth: 0 }}>
                  <div style={{ fontSize: 15, fontWeight: 800, color: 'var(--dark)' }}>{s.title}</div>
                  <div style={{ fontSize: 12, color: 'var(--muted)' }}>
                    {courseName(s.course_id)} · {fmtDate(s.created_at)}
                    {s.tutor_id !== user?.id && <> · <b style={{ color: 'var(--dark)' }}>Grupo de {tutors[s.tutor_id] || 'otro tutor'}</b></>}
                  </div>
                </div>
                <span style={{ fontSize: 12, fontWeight: 700, padding: '4px 10px', borderRadius: 20,
                  background: s.closed_at ? 'var(--bg-alt)' : '#DBEAFE', color: s.closed_at ? 'var(--muted)' : '#1D4ED8' }}>
                  {s.closed_at ? 'Cerrado' : s.post_open ? 'Salida abierta' : s.pre_open ? 'Entrada abierta' : 'En pausa'}
                </span>
                <span style={{ fontFamily: 'monospace', fontSize: 14, fontWeight: 800, color: 'var(--muted)' }}>{s.code}</span>
              </button>
            ))}
          </div>
        )}
    </div>
  )
}

// ── QR de una prueba ──
const QrCard = ({ session, phase, onToggle, busy, onProject, readOnly }) => {
  const open = phase === 'pre' ? session.pre_open : session.post_open
  const closed = !!session.closed_at
  const url = prepostUrl(session.code, phase)
  const [copied, setCopied] = React.useState(false)
  const copy = async () => { try { await navigator.clipboard.writeText(url); setCopied(true); setTimeout(() => setCopied(false), 1500) } catch {} }
  return (
    <div style={{ ...card, flex: 1, minWidth: 260, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 10,
      borderTop: `5px solid ${phase === 'pre' ? '#6b7280' : '#2563eb'}` }}>
      <div style={{ fontSize: 16, fontWeight: 800, color: 'var(--dark)' }}>Prueba de {PHASES[phase]}</div>
      <div style={{ fontSize: 12, fontWeight: 700, color: open && !closed ? 'var(--success)' : 'var(--muted)' }}>
        {closed ? 'Grupo cerrado' : open ? '● Abierta: los asistentes pueden responder' : '○ Cerrada'}
      </div>
      {open && !closed ? (
        <>
          <img src={qrSrc(url, 240)} alt={`QR de la prueba de ${PHASES[phase]}`} width={200} height={200} style={{ borderRadius: 10, background: '#fff' }} />
          <div style={{ fontSize: 11, color: 'var(--muted)', wordBreak: 'break-all', textAlign: 'center' }}>{url}</div>
          <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap', justifyContent: 'center' }}>
            <Btn variant="gradient" size="sm" onClick={() => onProject(phase)}>⛶ Proyectar</Btn>
            <Btn variant="secondary" size="sm" onClick={copy}>{copied ? '✓ Copiado' : '🔗 Copiar enlace'}</Btn>
            {!readOnly && <Btn variant="secondary" size="sm" disabled={busy} onClick={() => onToggle(phase, false)}>Cerrar prueba</Btn>}
          </div>
        </>
      ) : !closed && (
        <div style={{ padding: '24px 0', textAlign: 'center' }}>
          <p style={{ fontSize: 13, color: 'var(--muted)', marginBottom: 12, maxWidth: 240 }}>
            {phase === 'post' ? 'Ábrela al terminar la capacitación. Antes, nadie puede responderla.' : 'Nadie puede responderla ahora.'}
          </p>
          {!readOnly && <Btn variant="gradient" disabled={busy} onClick={() => onToggle(phase, true)}>
            {phase === 'post' ? '🔓 Abrir prueba de salida' : '🔓 Abrir prueba de entrada'}
          </Btn>}
        </div>
      )}
    </div>
  )
}

const ProjectOverlay = ({ session, phase, onClose }) => {
  React.useEffect(() => {
    const k = (e) => { if (e.key === 'Escape') onClose() }
    window.addEventListener('keydown', k); return () => window.removeEventListener('keydown', k)
  }, [onClose])
  const url = prepostUrl(session.code, phase)
  return createPortal(
    <div onClick={onClose} style={{ position: 'fixed', inset: 0, zIndex: 6000, background: '#0f172a', color: '#fff',
      display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', gap: 18, padding: 24, cursor: 'pointer' }}>
      <div style={{ fontSize: 'clamp(22px,4vw,44px)', fontWeight: 800, textAlign: 'center' }}>Prueba de {PHASES[phase]}</div>
      <div style={{ fontSize: 'clamp(14px,2vw,22px)', opacity: .8, textAlign: 'center' }}>Escanea el código con la cámara de tu celular</div>
      <img src={qrSrc(url, 600)} alt="" style={{ width: 'min(62vh, 80vw)', height: 'min(62vh, 80vw)', background: '#fff', borderRadius: 18, padding: 12 }} />
      <div style={{ fontSize: 'clamp(13px,1.6vw,18px)', opacity: .7 }}>{session.title}</div>
      <div style={{ fontSize: 13, opacity: .5 }}>Clic o Esc para cerrar</div>
    </div>, document.body)
}

// ── Informe PDF del grupo ──
const GroupPrint = ({ session, courseName, tutorName, reports, summary }) => {
  const qPre = questionStats(reports, 'pre'), qPost = questionStats(reports, 'post')
  const th = { textAlign: 'left', fontSize: 11, color: '#6b7280', padding: '6px 8px', borderBottom: '2px solid #e5e7eb' }
  const td = { fontSize: 12, color: '#1a1a2e', padding: '6px 8px', borderBottom: '1px solid #f0f0f0' }
  const QTable = ({ title, rows }) => !rows.length ? null : (
    <div style={{ marginTop: 16, breakInside: 'avoid' }}>
      <div style={{ fontSize: 14, fontWeight: 800, marginBottom: 6 }}>{title}</div>
      <table style={{ width: '100%', borderCollapse: 'collapse' }}><thead><tr><th style={th}>Pregunta</th><th style={{ ...th, textAlign: 'right' }}>Aciertos</th></tr></thead>
        <tbody>{rows.map((r, i) => <tr key={i}><td style={{ ...td, whiteSpace: 'pre-line' }}>{i + 1}. {r.question}</td><td style={{ ...td, textAlign: 'right', whiteSpace: 'nowrap', fontWeight: 700 }}>{r.ok}/{r.total} · {r.pct}%</td></tr>)}</tbody>
      </table>
    </div>
  )
  return (
    <div id="prepost-print" style={{ background: '#fff', color: '#1a1a2e', padding: 4 }}>
      <div style={{ height: 6, background: 'linear-gradient(90deg,#2563eb,#7c3aed,#ec671a)', borderRadius: 3, marginBottom: 14 }} />
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', gap: 12 }}>
        <div>
          <div style={{ fontSize: 11, color: '#6b7280', textTransform: 'uppercase', letterSpacing: 1 }}>Capacitación CEINFES · Informe de entrada y salida</div>
          <h1 style={{ fontSize: 22, margin: '4px 0' }}>{courseName}</h1>
          <div style={{ fontSize: 13, color: '#4b5563' }}>{session.title} · Tutor: {tutorName} · {fmtDate(session.created_at)}</div>
        </div>
        <LogoImg h={30} />
      </div>
      <div style={{ display: 'flex', gap: 10, marginTop: 16, flexWrap: 'wrap' }}>
        {[['Asistentes', summary.asistentes], ['Con las dos pruebas', summary.conAmbas],
          ['Promedio entrada', summary.promEntrada === null ? '—' : summary.promEntrada + '%'],
          ['Promedio salida', summary.promSalida === null ? '—' : summary.promSalida + '%'],
          ['Avance promedio', summary.promAvance === null ? '—' : (summary.promAvance > 0 ? '+' : '') + summary.promAvance + ' pts'],
          ['Mejoraron', `${summary.mejoraron} de ${summary.conAmbas}`]].map(([k, v]) => (
          <div key={k} style={{ flex: 1, minWidth: 100, border: '1px solid #e5e7eb', borderRadius: 10, padding: '8px 10px' }}>
            <div style={{ fontSize: 10, color: '#6b7280', textTransform: 'uppercase', letterSpacing: .5 }}>{k}</div>
            <div style={{ fontSize: 18, fontWeight: 800 }}>{v}</div>
          </div>
        ))}
      </div>
      <div style={{ marginTop: 18 }}>
        <div style={{ fontSize: 14, fontWeight: 800, marginBottom: 6 }}>Resultados por asistente</div>
        <table style={{ width: '100%', borderCollapse: 'collapse' }}>
          <thead><tr><th style={th}>Asistente</th><th style={th}>Correo</th><th style={{ ...th, textAlign: 'right' }}>Entrada</th><th style={{ ...th, textAlign: 'right' }}>Salida</th><th style={{ ...th, textAlign: 'right' }}>Avance</th></tr></thead>
          <tbody>{reports.map(r => (
            <tr key={r.participantId}>
              <td style={td}>{r.nombre}</td><td style={{ ...td, color: '#6b7280' }}>{r.correo}</td>
              <td style={{ ...td, textAlign: 'right' }}>{r.pre ? `${r.pre.pct}% (${r.pre.correct}/${r.pre.total})` : '—'}</td>
              <td style={{ ...td, textAlign: 'right' }}>{r.post ? `${r.post.pct}% (${r.post.correct}/${r.post.total})` : '—'}</td>
              <td style={{ ...td, textAlign: 'right', fontWeight: 700, color: r.delta > 0 ? '#0d9488' : r.delta < 0 ? '#dc2626' : '#6b7280' }}>
                {r.delta === null ? '—' : `${r.delta > 0 ? '+' : ''}${r.delta} pts`}</td>
            </tr>))}</tbody>
        </table>
      </div>
      <QTable title="Aciertos por pregunta — entrada" rows={qPre} />
      <QTable title="Aciertos por pregunta — salida" rows={qPost} />
      {reports.map(r => (
        <div key={r.participantId} className="pp-page" style={{ paddingTop: 10 }}>
          <div style={{ fontSize: 10, color: '#6b7280', textTransform: 'uppercase', letterSpacing: 1, marginBottom: 6 }}>{courseName} · {session.title}</div>
          <PrePostReport report={r} compact />
        </div>
      ))}
    </div>
  )
}

// ── Detalle de un grupo ──
const SessionDetail = ({ sessionId, onBack }) => {
  const isMobile = useMobile()
  const allCourses = useStore(s => s.courses || [])
  const user = useStore(s => s.user)
  const [data, setData] = React.useState(null)
  const [err, setErr] = React.useState('')
  const [busy, setBusy] = React.useState(false)
  const [project, setProject] = React.useState(null)
  const [printing, setPrinting] = React.useState(false)
  const [viewing, setViewing] = React.useState(null)
  const [tutors, setTutors] = React.useState({})
  React.useEffect(() => { listTutorNames().then(setTutors) }, [])

  const reload = React.useCallback(async () => {
    try { setData(await loadSessionData(sessionId)); setErr('') }
    catch { setErr('No se pudo cargar el grupo.') }
  }, [sessionId])
  React.useEffect(() => { reload() }, [reload])
  // Mientras alguna prueba está abierta, las respuestas llegan solas.
  const live = data && !data.session.closed_at && (data.session.pre_open || data.session.post_open)
  React.useEffect(() => {
    if (!live) return
    const t = setInterval(reload, 8000)
    return () => clearInterval(t)
  }, [live, reload])

  if (!data) return <div style={{ color: err ? 'var(--error)' : 'var(--muted)' }}>{err || 'Cargando…'}</div>
  const { session } = data
  const courseName = allCourses.find(c => c.id === session.course_id)?.name || 'Curso'
  const reports = buildGroupReports({ ...session, course_name: courseName }, data.participants, data.responses)
  const summary = groupSummary(reports)
  const tutorName = user?.id === session.tutor_id ? user?.name : (tutors[session.tutor_id] || 'CEINFES')
  // Solo el tutor dueño y el admin manejan el grupo; la supervisora solo lo ve.
  const canManage = user?.role === 'admin' || user?.id === session.tutor_id

  const toggle = async (phase, open) => {
    setBusy(true)
    try { await updateSession(session.id, phase === 'pre' ? { pre_open: open } : { post_open: open }); await reload() }
    catch { setErr('No se pudo cambiar la prueba.') }
    setBusy(false)
  }
  const closeGroup = async () => {
    if (!window.confirm('¿Cerrar el grupo? Nadie podrá responder más pruebas. Los resultados se conservan.')) return
    setBusy(true)
    try { await updateSession(session.id, { closed_at: new Date().toISOString(), pre_open: false, post_open: false }); await reload() } catch {}
    setBusy(false)
  }
  const removeGroup = async () => {
    const n = reports.length
    const msg = `¿Borrar el grupo «${session.title}»?\n\n` + (n
      ? `Se borrarán también ${n} asistente${n !== 1 ? 's' : ''} y sus respuestas. Si necesitas el informe, descarga antes el PDF.`
      : 'No tiene asistentes.') + '\n\nEsta acción no se puede deshacer.'
    if (!window.confirm(msg)) return
    setBusy(true)
    try { await deleteSession(session.id); onBack() }
    catch (e) { setErr(e?.message || 'No se pudo borrar el grupo.'); setBusy(false) }
  }
  const removePart = async (r) => {
    if (!window.confirm(`¿Quitar a ${r.nombre} (${r.correo}) y sus respuestas? Úsalo para pruebas o registros duplicados.`)) return
    try { await deleteParticipant(r.participantId); await reload() } catch { setErr('No se pudo quitar.') }
  }
  const printPdf = () => { setPrinting(true); setTimeout(() => { window.print(); setPrinting(false) }, 300) }

  const th = { textAlign: 'left', fontSize: 11, fontWeight: 700, color: 'var(--muted)', textTransform: 'uppercase', letterSpacing: .5, padding: '8px 10px', borderBottom: '1px solid var(--border)' }
  const td = { fontSize: 13, color: 'var(--dark)', padding: '9px 10px', borderBottom: '1px solid var(--border)' }

  return (
    <div>
      <style>{PRINT_CSS}</style>
      <div className="no-print">
        <button onClick={onBack} style={{ background: 'none', border: 'none', color: 'var(--muted)', cursor: 'pointer', fontFamily: 'var(--font)', fontSize: 13, padding: 0, marginBottom: 10 }}>← Grupos</button>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', gap: 12, flexWrap: 'wrap', marginBottom: 16 }}>
          <div>
            <h2 style={{ fontSize: 22, fontWeight: 800, color: 'var(--dark)', marginBottom: 2 }}>{session.title}</h2>
            <div style={{ fontSize: 13, color: 'var(--muted)' }}>{courseName} · código <b style={{ fontFamily: 'monospace' }}>{session.code}</b> · {fmtDate(session.created_at)}</div>
          </div>
          <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
            <Btn variant="gradient" disabled={!reports.length} onClick={printPdf}>📄 Informe PDF</Btn>
            {canManage && !session.closed_at && <Btn variant="secondary" disabled={busy} onClick={closeGroup}>Cerrar grupo</Btn>}
            {canManage && <Btn variant="danger" disabled={busy} onClick={removeGroup}>🗑️ Borrar grupo</Btn>}
          </div>
        </div>
        {err && <div style={{ color: 'var(--error)', fontSize: 13, marginBottom: 12 }}>⚠️ {err}</div>}
        {!canManage && (
          <div style={{ ...card, background: '#EFF6FF', borderColor: '#BFDBFE', color: '#1E40AF', fontSize: 13, marginBottom: 14 }}>
            👁 Grupo de {tutorName}: puedes ver el avance y descargar el informe. Abrir o cerrar las pruebas lo hace su tutor.
          </div>
        )}

        <div style={{ display: 'flex', gap: 14, flexWrap: 'wrap', marginBottom: 16 }}>
          <QrCard session={session} phase="pre" onToggle={toggle} busy={busy} onProject={setProject} readOnly={!canManage} />
          <QrCard session={session} phase="post" onToggle={toggle} busy={busy} onProject={setProject} readOnly={!canManage} />
        </div>

        <div style={{ display: 'grid', gridTemplateColumns: isMobile ? 'repeat(2,1fr)' : 'repeat(5,1fr)', gap: 10, marginBottom: 16 }}>
          {[['Asistentes', summary.asistentes], ['Entrada', summary.conEntrada], ['Salida', summary.conSalida],
            ['Promedio', summary.promEntrada === null ? '—' : `${summary.promEntrada}% → ${summary.promSalida ?? '—'}${summary.promSalida === null ? '' : '%'}`],
            ['Avance prom.', summary.promAvance === null ? '—' : `${summary.promAvance > 0 ? '+' : ''}${summary.promAvance} pts`]].map(([k, v]) => (
            <div key={k} style={{ ...card, padding: '10px 12px' }}>
              <div style={{ fontSize: 11, fontWeight: 700, color: 'var(--muted)', textTransform: 'uppercase' }}>{k}</div>
              <div style={{ fontSize: 18, fontWeight: 800, color: 'var(--dark)' }}>{v}</div>
            </div>
          ))}
        </div>

        <div style={{ ...card, padding: 0, overflowX: 'auto' }}>
          <table style={{ width: '100%', borderCollapse: 'collapse', minWidth: 560 }}>
            <thead><tr><th style={th}>Asistente</th><th style={{ ...th, textAlign: 'right' }}>Entrada</th><th style={{ ...th, textAlign: 'right' }}>Salida</th><th style={{ ...th, textAlign: 'right' }}>Avance</th><th style={th}></th></tr></thead>
            <tbody>
              {reports.length === 0 && <tr><td colSpan={5} style={{ ...td, textAlign: 'center', color: 'var(--muted)', padding: 24 }}>Aún no responde nadie. {live ? 'Se actualiza solo.' : ''}</td></tr>}
              {reports.map(r => (
                <tr key={r.participantId}>
                  <td style={td}><div style={{ fontWeight: 700 }}>{r.nombre}</div><div style={{ fontSize: 12, color: 'var(--muted)' }}>{r.correo}</div></td>
                  <td style={{ ...td, textAlign: 'right' }}>{r.pre ? `${r.pre.pct}%` : '—'}</td>
                  <td style={{ ...td, textAlign: 'right' }}>{r.post ? `${r.post.pct}%` : '—'}</td>
                  <td style={{ ...td, textAlign: 'right', fontWeight: 800, color: r.delta > 0 ? 'var(--success)' : r.delta < 0 ? 'var(--error)' : 'var(--muted)' }}>
                    {r.delta === null ? '—' : `${r.delta > 0 ? '+' : ''}${r.delta}`}</td>
                  <td style={{ ...td, whiteSpace: 'nowrap', textAlign: 'right' }}>
                    <button onClick={() => setViewing(r)} title="Ver detalle" style={{ background: 'none', border: 'none', cursor: 'pointer', fontSize: 16 }}>👁</button>
                    {canManage && <button onClick={() => removePart(r)} title="Quitar" style={{ background: 'none', border: 'none', cursor: 'pointer', fontSize: 16 }}>🗑️</button>}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        {live && <p style={{ fontSize: 12, color: 'var(--muted)', marginTop: 8 }}>Se actualiza cada pocos segundos mientras haya una prueba abierta.</p>}
      </div>

      <Modal open={!!viewing} onClose={() => setViewing(null)} title="Detalle del asistente" width={640}>
        {viewing && <PrePostReport report={viewing} />}
      </Modal>
      {project && <ProjectOverlay session={session} phase={project} onClose={() => setProject(null)} />}
      {printing && createPortal(<GroupPrint session={session} courseName={courseName} tutorName={tutorName} reports={reports} summary={summary} />, document.body)}
    </div>
  )
}

const PrePostHost = () => {
  const isMobile = useMobile()
  const [openId, setOpenId] = React.useState(null)
  return (
    <div style={{ height: '100%', overflowY: 'auto', background: 'var(--bg)' }}>
      <div style={{ maxWidth: 960, margin: '0 auto', padding: isMobile ? '16px 12px 48px' : '24px 24px 60px' }}>
        {openId ? <SessionDetail sessionId={openId} onBack={() => setOpenId(null)} /> : <SessionList onOpen={setOpenId} />}
      </div>
    </div>
  )
}

export default PrePostHost
