import React from 'react'
import { useStore } from '../store/store.jsx'
import { LogoImg, useMobile } from '../components/ui.jsx'
import PrePostReport from '../components/PrePostReport.jsx'
import { parsePrepostNode, fetchTest, lookupParticipant, submitTest, buildReport, LETTERS, PHASES } from '../lib/prepost.js'

// =============================================
// Capacitación CEINFES — prueba de entrada / salida por QR (0097).
// Página PÚBLICA: #/prueba/<CÓDIGO>-entrada | -salida. El asistente no tiene
// cuenta: se identifica con nombre y correo (el correo une las dos pruebas).
// Al enviar la de salida ve su informe (entrada vs. salida) y puede guardarlo
// en PDF. Las respuestas en curso se guardan en el navegador: recargar no las
// pierde.
// =============================================

const PRINT_CSS = `
  @media print {
    body * { visibility: hidden !important; }
    #prepost-me-print, #prepost-me-print * { visibility: visible !important; }
    #prepost-me-print { position: absolute; left: 0; top: 0; width: 100%; padding: 0 20px;
      -webkit-print-color-adjust: exact !important; print-color-adjust: exact !important; }
    .no-print { display: none !important; }
    .pp-scroll { height: auto !important; overflow: visible !important; }
  }
`
const EMAIL_RE = /^[^@\s]+@[^@\s]+\.[^@\s]+$/
const draftKey = (code, phase) => `experia:prueba:${code}:${phase}`
const readDraft = (k) => { try { return JSON.parse(localStorage.getItem(k) || 'null') } catch { return null } }

const Card = ({ children, style }) => (
  <div style={{ background: 'var(--white)', borderRadius: 18, border: '1px solid var(--border)', boxShadow: 'var(--sh-sm)', padding: 22, ...style }}>{children}</div>
)
const inp = { width: '100%', boxSizing: 'border-box', padding: '13px 14px', borderRadius: 12, border: '1.5px solid var(--border)',
  fontFamily: 'var(--font)', fontSize: 16, outline: 'none', background: 'var(--white)', color: 'var(--dark)' }
const primaryBtn = (disabled) => ({ width: '100%', minHeight: 52, borderRadius: 14, border: 'none', fontFamily: 'var(--font)', fontSize: 16, fontWeight: 800,
  cursor: disabled ? 'not-allowed' : 'pointer', color: '#fff', background: disabled ? '#9ca3af' : 'linear-gradient(135deg,#2563eb,#7c3aed)' })

const Message = ({ icon, title, children }) => (
  <Card style={{ textAlign: 'center' }}>
    <div style={{ fontSize: 44, marginBottom: 8 }}>{icon}</div>
    <h2 style={{ fontSize: 20, fontWeight: 800, color: 'var(--dark)', marginBottom: 8 }}>{title}</h2>
    <div style={{ fontSize: 15, color: 'var(--text-sec)', lineHeight: 1.6 }}>{children}</div>
  </Card>
)

const PrePostPlay = () => {
  const nodeId = useStore(s => s.nodeId)
  const isMobile = useMobile()
  const target = React.useMemo(() => parsePrepostNode(nodeId), [nodeId])
  const [test, setTest] = React.useState(undefined)   // undefined = cargando, null = no existe
  const [loadErr, setLoadErr] = React.useState('')
  const [step, setStep] = React.useState('id')        // id | test | done
  const [nombre, setNombre] = React.useState('')
  const [correo, setCorreo] = React.useState('')
  const [consent, setConsent] = React.useState(false)
  const [known, setKnown] = React.useState(null)      // resultado de prepost_lookup
  const [answers, setAnswers] = React.useState([])
  const [sending, setSending] = React.useState(false)
  const [err, setErr] = React.useState('')
  const [result, setResult] = React.useState(null)

  const key = target ? draftKey(target.code, target.phase) : null

  const load = React.useCallback(async () => {
    if (!target) return
    setLoadErr('')
    try {
      const t = await fetchTest(target.code, target.phase)
      setTest(t || null)
      const d = readDraft(draftKey(target.code, target.phase))
      if (t && d) {
        setNombre(d.nombre || ''); setCorreo(d.correo || ''); setConsent(!!d.consent)
        if (Array.isArray(d.answers) && d.answers.length === t.questions.length) setAnswers(d.answers)
        if (d.step === 'test') setStep('test')
      }
      if (t && (!d || !Array.isArray(d.answers) || d.answers.length !== t.questions.length)) setAnswers(t.questions.map(() => null))
    } catch (e) {
      setLoadErr('No pudimos cargar la prueba. Revisa tu conexión e inténtalo de nuevo.')
    }
  }, [target])
  React.useEffect(() => { load() }, [load])

  // Borrador local: nombre, correo y respuestas en curso.
  React.useEffect(() => {
    if (!key || !test || step === 'done') return
    try { localStorage.setItem(key, JSON.stringify({ nombre, correo, consent, answers, step })) } catch {}
  }, [key, test, nombre, correo, consent, answers, step])

  const checkEmail = async () => {
    const c = correo.trim()
    if (!EMAIL_RE.test(c) || !target) { setKnown(null); return }
    try {
      const k = await lookupParticipant(target.code, c)
      setKnown(k || null)
      if (k?.nombre && target.phase === 'post' && !nombre.trim()) setNombre(k.nombre)
    } catch { setKnown(null) }
  }

  if (!target) return <Shell isMobile={isMobile}><Message icon="🔗" title="Enlace no válido">Escanea de nuevo el código QR que te mostró tu tutor.</Message></Shell>
  if (loadErr) return <Shell isMobile={isMobile}><Message icon="📶" title="Sin conexión">{loadErr}<div style={{ marginTop: 14 }}><button onClick={load} style={primaryBtn(false)}>Reintentar</button></div></Message></Shell>
  if (test === undefined) return <Shell isMobile={isMobile}><Message icon="⏳" title="Cargando la prueba…" /></Shell>
  if (test === null) return <Shell isMobile={isMobile}><Message icon="❓" title="No encontramos esta prueba">Revisa que el código sea el que te mostró tu tutor.</Message></Shell>

  const phaseWord = PHASES[target.phase]
  const header = (
    <div style={{ textAlign: 'center', marginBottom: 18 }}>
      <div style={{ fontSize: 12, fontWeight: 700, color: 'var(--muted)', textTransform: 'uppercase', letterSpacing: 1 }}>{test.course}</div>
      <h1 style={{ fontSize: isMobile ? 22 : 26, fontWeight: 800, color: 'var(--dark)', margin: '4px 0' }}>Prueba de {phaseWord}</h1>
      <div style={{ fontSize: 13, color: 'var(--muted)' }}>{test.title}</div>
    </div>
  )

  if (step === 'done' && result) {
    if (target.phase === 'pre') return (
      <Shell isMobile={isMobile}>{header}
        <Message icon={result.status === 'already' ? '📬' : '🎉'} title={result.status === 'already' ? 'Ya habías respondido' : `¡Listo, ${nombre.trim().split(' ')[0]}!`}>
          {result.status === 'already'
            ? 'Con este correo ya está guardada tu prueba de entrada. No hace falta responderla otra vez.'
            : 'Guardamos tus respuestas. Al final de la capacitación tu tutor te mostrará otro código QR para la prueba de salida. Usa el mismo correo.'}
        </Message>
      </Shell>
    )
    const rep = buildReport(result.report)
    return (
      <Shell isMobile={isMobile}>
        <style>{PRINT_CSS}</style>
        {header}
        <Card>
          <div id="prepost-me-print">
            <div style={{ fontSize: 12, color: '#6b7280', marginBottom: 2 }}>CEINFES · {rep.course}</div>
            <h2 style={{ fontSize: 20, fontWeight: 800, color: '#1a1a2e', marginBottom: 4 }}>Tu informe de la capacitación</h2>
            {result.status === 'already' && <div className="no-print" style={{ fontSize: 13, color: '#92400e', marginBottom: 10 }}>Ya habías enviado esta prueba. Este es tu informe.</div>}
            {!rep.pre && <div style={{ fontSize: 13, color: '#92400e', marginBottom: 10 }}>No encontramos tu prueba de entrada con el correo {rep.correo}. El avance necesita las dos pruebas.</div>}
            <PrePostReport report={rep} self />
          </div>
          <div className="no-print" style={{ marginTop: 18 }}>
            <button onClick={() => window.print()} style={primaryBtn(false)}>📄 Guardar mi informe en PDF</button>
            <p style={{ fontSize: 12, color: 'var(--muted)', textAlign: 'center', marginTop: 8 }}>Descárgalo ahora: es tu copia del informe.</p>
          </div>
        </Card>
      </Shell>
    )
  }

  if (!test.open) return (
    <Shell isMobile={isMobile}>{header}
      <Message icon="🔒" title={target.phase === 'post' ? 'La prueba de salida aún no está abierta' : 'Esta prueba está cerrada'}>
        {target.phase === 'post' ? 'Tu tutor la abrirá al final de la capacitación. Vuelve a escanear el código cuando te lo indique.' : 'Pregúntale a tu tutor.'}
      </Message>
    </Shell>
  )

  const total = test.questions.length
  const answered = answers.filter(a => a !== null).length

  // already = el correo ya respondió esta prueba: el servidor devuelve lo guardado
  // (y el informe, en la salida) sin mirar las respuestas.
  const send = async (already = false) => {
    if (!already && answered < total) { setErr('Responde todas las preguntas.'); return }
    setSending(true); setErr('')
    try {
      const r = await submitTest(target.code, target.phase, nombre.trim(), correo.trim(), answers)
      if (r?.status === 'ok' || r?.status === 'already') {
        try { localStorage.removeItem(key) } catch {}
        setResult(r); setStep('done')
      } else if (r?.status === 'closed') {
        setErr('Esta prueba se cerró. Pregúntale a tu tutor.')
      } else {
        setErr(r?.message || 'No pudimos guardar tus respuestas. Inténtalo de nuevo.')
      }
    } catch {
      setErr('No pudimos guardar tus respuestas. Revisa tu conexión e inténtalo de nuevo: tus respuestas siguen aquí.')
    }
    setSending(false)
  }

  if (step === 'id') {
    const emailOk = EMAIL_RE.test(correo.trim())
    const nameOk = nombre.trim().length >= 3
    const alreadyDone = known && (target.phase === 'pre' ? known.has_pre : known.has_post)
    const canGo = emailOk && nameOk && consent
    return (
      <Shell isMobile={isMobile}>{header}
        <Card>
          <p style={{ fontSize: 15, color: 'var(--text-sec)', lineHeight: 1.6, marginBottom: 16 }}>
            {target.phase === 'pre'
              ? 'Antes de empezar la capacitación, responde estas preguntas. No te preocupes si no sabes alguna: sirven para medir cuánto aprendes.'
              : 'Ya terminó la capacitación. Responde estas preguntas con el MISMO correo que usaste en la prueba de entrada.'}
          </p>
          <label style={{ display: 'block', fontSize: 13, fontWeight: 700, color: 'var(--dark)', marginBottom: 6 }}>Correo electrónico</label>
          <input type="email" inputMode="email" autoComplete="email" value={correo} onChange={e => { setCorreo(e.target.value); setKnown(null) }}
            onBlur={checkEmail} placeholder="tucorreo@ejemplo.com" style={inp} />
          {target.phase === 'post' && known?.nombre && !alreadyDone && (
            <div style={{ fontSize: 13, color: 'var(--success)', marginTop: 6 }}>✓ Encontramos tu prueba de entrada, {known.nombre}.</div>
          )}
          {target.phase === 'post' && emailOk && known === null && (
            <div style={{ fontSize: 12, color: 'var(--muted)', marginTop: 6 }}>Si no usaste este correo en la prueba de entrada, no podremos mostrar tu avance.</div>
          )}
          <label style={{ display: 'block', fontSize: 13, fontWeight: 700, color: 'var(--dark)', margin: '14px 0 6px' }}>Nombre completo</label>
          <input autoComplete="name" value={nombre} onChange={e => setNombre(e.target.value)} placeholder="Nombres y apellidos" style={inp} />
          <label style={{ display: 'flex', gap: 10, alignItems: 'flex-start', marginTop: 16, fontSize: 13, color: 'var(--text-sec)', lineHeight: 1.5, cursor: 'pointer' }}>
            <input type="checkbox" checked={consent} onChange={e => setConsent(e.target.checked)} style={{ width: 20, height: 20, marginTop: 1, flexShrink: 0 }} />
            <span>Autorizo a CEINFES a usar mi nombre y correo para registrar mis resultados de esta capacitación.</span>
          </label>
          {alreadyDone && (
            <div style={{ marginTop: 14, padding: '10px 12px', borderRadius: 10, background: '#fef3c7', fontSize: 13, color: '#92400e' }}>
              Con este correo ya respondiste esta prueba.{target.phase === 'post' ? ' Continúa para ver tu informe.' : ''}
            </div>
          )}
          {err && <div role="alert" style={{ fontSize: 14, color: 'var(--error)', fontWeight: 600, marginTop: 12 }}>{err}</div>}
          <div style={{ marginTop: 18 }}>
            <button disabled={!canGo || sending} style={primaryBtn(!canGo)}
              onClick={() => (alreadyDone ? send(true) : setStep('test'))}>
              {alreadyDone ? (target.phase === 'post' ? 'Ver mi informe' : 'Continuar') : 'Empezar la prueba'}
            </button>
          </div>
        </Card>
      </Shell>
    )
  }

  // step === 'test'
  return (
    <Shell isMobile={isMobile}>{header}
      <div style={{ position: 'sticky', top: 0, zIndex: 5, background: 'var(--bg)', padding: '6px 0 10px' }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 13, fontWeight: 700, color: 'var(--text-sec)', marginBottom: 6 }}>
          <span>{nombre.trim()}</span><span>{answered} de {total}</span>
        </div>
        <div style={{ height: 8, borderRadius: 4, background: 'var(--border)', overflow: 'hidden' }}>
          <div style={{ height: '100%', width: `${(answered / total) * 100}%`, background: 'linear-gradient(90deg,#2563eb,#7c3aed)', transition: 'width .2s' }} />
        </div>
      </div>
      <div style={{ display: 'flex', flexDirection: 'column', gap: 14 }}>
        {test.questions.map((q, i) => (
          <Card key={q.id || i} style={{ padding: 18 }}>
            <div style={{ fontSize: 16, fontWeight: 700, color: 'var(--dark)', lineHeight: 1.5, marginBottom: 12, whiteSpace: 'pre-line' }}>{i + 1}. {q.question}</div>
            {q.image && <img src={q.image} alt="" style={{ maxWidth: '100%', borderRadius: 10, marginBottom: 12 }} />}
            <div role="radiogroup" style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
              {(q.options || []).map((opt, j) => {
                const sel = answers[i] === j
                return (
                  <button key={j} role="radio" aria-checked={sel}
                    onClick={() => setAnswers(a => a.map((v, k) => (k === i ? j : v)))}
                    style={{ display: 'flex', gap: 10, alignItems: 'flex-start', textAlign: 'left', width: '100%', minHeight: 48, padding: '11px 12px',
                      borderRadius: 12, cursor: 'pointer', fontFamily: 'var(--font)', fontSize: 15, lineHeight: 1.45, color: 'var(--dark)',
                      border: `2px solid ${sel ? '#2563eb' : 'var(--border)'}`, background: sel ? 'rgba(37,99,235,.08)' : 'var(--white)' }}>
                    <span style={{ flexShrink: 0, width: 26, height: 26, borderRadius: '50%', display: 'flex', alignItems: 'center', justifyContent: 'center',
                      fontSize: 13, fontWeight: 800, background: sel ? '#2563eb' : 'var(--bg-alt)', color: sel ? '#fff' : 'var(--muted)' }}>{LETTERS[j]}</span>
                    <span>{opt}</span>
                  </button>
                )
              })}
            </div>
          </Card>
        ))}
      </div>
      <div style={{ margin: '18px 0 8px' }}>
        {err && <div role="alert" style={{ fontSize: 14, color: 'var(--error)', fontWeight: 600, marginBottom: 10, textAlign: 'center' }}>{err}</div>}
        <button disabled={sending || answered < total} onClick={() => send()} style={primaryBtn(sending || answered < total)}>
          {sending ? 'Enviando…' : answered < total ? `Te faltan ${total - answered} pregunta${total - answered !== 1 ? 's' : ''}` : 'Enviar mis respuestas'}
        </button>
        <button onClick={() => setStep('id')} style={{ width: '100%', marginTop: 10, background: 'none', border: 'none', color: 'var(--muted)', fontFamily: 'var(--font)', fontSize: 14, cursor: 'pointer', padding: 8 }}>
          ← Cambiar nombre o correo
        </button>
      </div>
    </Shell>
  )
}

// Pantalla fuera del shell: contenedor propio de alto fijo con scroll (html/body
// tienen overflow:hidden) y centrado con margin:auto, no justifyContent.
const Shell = ({ children, isMobile }) => (
  <div className="pp-scroll" style={{ height: '100vh', overflowY: 'auto', background: 'var(--bg)', WebkitOverflowScrolling: 'touch' }}>
    <div style={{ maxWidth: 640, margin: '0 auto', padding: isMobile ? '16px 14px 40px' : '32px 20px 60px' }}>
      <div className="no-print" style={{ display: 'flex', justifyContent: 'center', marginBottom: 16 }}><LogoImg h={28} /></div>
      {children}
    </div>
  </div>
)

export default PrePostPlay
