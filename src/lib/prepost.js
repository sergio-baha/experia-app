// Capacitación CEINFES: prueba de entrada y de salida por QR (0097).
// Lógica PURA del informe (la usan el asistente y el tutor) + las
// llamadas a Supabase. La calificación vale la del servidor; aquí solo se arma
// el detalle pregunta a pregunta para mostrarlo.
import { supabase } from './supabaseClient.js'

export const PROD_BASE = 'https://experia-app.pages.dev'
export const PHASES = { pre: 'entrada', post: 'salida' }
const PHASE_BY_WORD = { entrada: 'pre', salida: 'post' }

// URL pública de una prueba: #/prueba/<CÓDIGO>-entrada | -salida
export const prepostUrl = (code, phase) => `${PROD_BASE}/#/prueba/${code}-${PHASES[phase]}`
export const parsePrepostNode = (nodeId) => {
  const m = /^([A-Za-z0-9]{4,10})-(entrada|salida)$/.exec(nodeId || '')
  return m ? { code: m[1].toUpperCase(), phase: PHASE_BY_WORD[m[2]] } : null
}
export const qrSrc = (url, size = 320) =>
  `https://api.qrserver.com/v1/create-qr-code/?size=${size}x${size}&margin=8&data=${encodeURIComponent(url)}`

export const LETTERS = ['A', 'B', 'C', 'D', 'E', 'F']
export const pct = (correct, total) => (total ? Math.round((correct / total) * 100) : 0)

// Detalle de una fase: [{ question, options, correct, chosen, ok }]
export const phaseDetail = (questions = [], answers = []) =>
  questions.map((q, i) => {
    const chosen = Number.isInteger(answers?.[i]) ? answers[i] : null
    const correct = Number.isInteger(q.correct) ? q.correct : Number(q.correct)
    return { id: q.id, question: q.question, options: q.options || [], correct, chosen, ok: chosen !== null && chosen === correct }
  })

const phaseSummary = (ph) => {
  if (!ph) return null
  const detail = phaseDetail(ph.questions, ph.answers)
  const correct = Number.isInteger(ph.correct) ? ph.correct : detail.filter(d => d.ok).length
  const total = ph.total || detail.length
  return { correct, total, pct: pct(correct, total), submittedAt: ph.submitted_at || null, detail }
}

// Mensaje del avance, en puntos porcentuales. Con ambas pruebas.
export const avanceLabel = (delta) => {
  if (delta === null || delta === undefined) return null
  if (delta >= 40) return { text: 'Gran avance', tone: 'up' }
  if (delta > 0)   return { text: 'Avanzó', tone: 'up' }
  if (delta === 0) return { text: 'Se mantuvo', tone: 'flat' }
  return { text: 'Bajó', tone: 'down' }
}

// Informe de un asistente a partir de { nombre, correo, pre, post } donde cada
// fase es { answers, correct, total, questions, submitted_at } o null.
export const buildReport = (raw) => {
  const pre = phaseSummary(raw?.pre)
  const post = phaseSummary(raw?.post)
  const delta = pre && post ? post.pct - pre.pct : null
  return { nombre: raw?.nombre || '', correo: raw?.correo || '', title: raw?.title || '', course: raw?.course || '',
    pre, post, delta, avance: avanceLabel(delta) }
}

// Reportes del grupo para el tutor, desde las filas de las tablas (RLS).
export const buildGroupReports = (session, participants = [], responses = []) => {
  const byPart = {}
  responses.forEach(r => { (byPart[r.participant_id] ||= {})[r.phase] = r })
  return participants.map(p => {
    const rs = byPart[p.id] || {}
    const ph = (phase, qs) => rs[phase] ? { ...rs[phase], questions: qs } : null
    return { participantId: p.id, ...buildReport({
      nombre: p.nombre, correo: p.correo, title: session?.title, course: session?.course_name,
      pre: ph('pre', session?.pre_questions), post: ph('post', session?.post_questions) }) }
  }).sort((a, b) => a.nombre.localeCompare(b.nombre, 'es'))
}

export const groupSummary = (reports) => {
  const withPre = reports.filter(r => r.pre), withPost = reports.filter(r => r.post)
  const both = reports.filter(r => r.pre && r.post)
  const avg = (xs) => (xs.length ? Math.round(xs.reduce((a, b) => a + b, 0) / xs.length) : null)
  return {
    asistentes: reports.length, conEntrada: withPre.length, conSalida: withPost.length, conAmbas: both.length,
    promEntrada: avg(withPre.map(r => r.pre.pct)), promSalida: avg(withPost.map(r => r.post.pct)),
    promAvance: avg(both.map(r => r.delta)), mejoraron: both.filter(r => r.delta > 0).length,
  }
}

// Acierto por pregunta en el grupo, para ver qué quedó claro y qué no.
export const questionStats = (reports, phase) => {
  const rows = reports.map(r => r[phase]).filter(Boolean)
  if (!rows.length) return []
  return rows[0].detail.map((d, i) => {
    const ok = rows.filter(r => r.detail[i]?.ok).length
    return { question: d.question, ok, total: rows.length, pct: pct(ok, rows.length) }
  })
}

// ── Supabase ──
export const fetchTest = async (code, phase) => {
  const { data, error } = await supabase.rpc('prepost_get_test', { p_code: code, p_phase: phase })
  if (error) throw error
  return data
}
export const lookupParticipant = async (code, correo) => {
  const { data, error } = await supabase.rpc('prepost_lookup', { p_code: code, p_correo: correo })
  if (error) throw error
  return data
}
export const submitTest = async (code, phase, nombre, correo, answers) => {
  const { data, error } = await supabase.rpc('prepost_submit',
    { p_code: code, p_phase: phase, p_nombre: nombre, p_correo: correo, p_answers: answers })
  if (error) throw error
  return data
}

export const createSession = async (courseId, title) => {
  const { data, error } = await supabase.rpc('create_prepost_session', { p_course_id: courseId, p_title: title })
  if (error) throw error
  return data
}
export const listSessions = async () => {
  const { data, error } = await supabase.from('prepost_sessions')
    .select('id, code, title, course_id, pre_open, post_open, closed_at, created_at, tutor_id')
    .order('created_at', { ascending: false })
  if (error) throw error
  return data || []
}
// Nombres de los tutores cuyos grupos ve esta persona sin ser suyos (supervisora, 0102).
// Sin la migración devuelve {} y el panel sigue como antes.
export const listTutorNames = async () => {
  const { data, error } = await supabase.rpc('prepost_tutor_names')
  if (error) return {}
  return Object.fromEntries((data || []).map(r => [r.tutor_id, r.name]))
}
export const loadSessionData = async (sessionId) => {
  const [s, p, r] = await Promise.all([
    supabase.from('prepost_sessions').select('*').eq('id', sessionId).single(),
    supabase.from('prepost_participants').select('*').eq('session_id', sessionId),
    supabase.from('prepost_responses').select('*').eq('session_id', sessionId),
  ])
  if (s.error) throw s.error
  return { session: s.data, participants: p.data || [], responses: r.data || [] }
}
export const updateSession = async (sessionId, fields) => {
  const { error } = await supabase.from('prepost_sessions').update(fields).eq('id', sessionId)
  if (error) throw error
}
// Borra el grupo con sus asistentes y respuestas (on delete cascade). RLS: el
// tutor dueño o un admin.
export const deleteSession = async (sessionId) => {
  const { data, error } = await supabase.from('prepost_sessions').delete().eq('id', sessionId).select('id')
  if (error) throw error
  if (!data?.length) throw new Error('No tienes permiso para borrar este grupo')
}
export const deleteParticipant = async (participantId) => {
  const { error } = await supabase.from('prepost_participants').delete().eq('id', participantId)
  if (error) throw error
}
