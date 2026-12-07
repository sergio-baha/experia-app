import React from 'react'
import { LETTERS } from '../lib/prepost.js'

// Informe de un asistente: entrada vs. salida + detalle pregunta a pregunta.
// Lo ven el asistente (al terminar la prueba de salida) y el tutor (PDF del
// grupo). Colores LITERALES: se imprime y no debe depender del tema.
const C = { ink: '#1a1a2e', sub: '#4b5563', muted: '#6b7280', line: '#e5e7eb', soft: '#f9fafb',
  blue: '#2563eb', ok: '#0d9488', bad: '#dc2626', okBg: '#f0fdfa', badBg: '#fef2f2' }

const ScoreBox = ({ label, ph, color }) => (
  <div style={{ flex: 1, minWidth: 110, padding: '12px 10px', borderRadius: 12, border: `1px solid ${C.line}`, textAlign: 'center', background: '#fff' }}>
    <div style={{ fontSize: 11, fontWeight: 700, color: C.muted, textTransform: 'uppercase', letterSpacing: 1 }}>{label}</div>
    {ph ? (
      <>
        <div style={{ fontSize: 28, fontWeight: 800, color, lineHeight: 1.2 }}>{ph.pct}%</div>
        <div style={{ fontSize: 12, color: C.muted }}>{ph.correct} de {ph.total} correctas</div>
      </>
    ) : <div style={{ fontSize: 13, color: C.muted, marginTop: 8 }}>Sin presentar</div>}
  </div>
)

const toneColor = (t) => (t === 'up' ? C.ok : t === 'down' ? C.bad : C.muted)

export const PrePostScores = ({ report }) => (
  <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
    <ScoreBox label="Entrada" ph={report.pre} color={C.muted} />
    <ScoreBox label="Salida" ph={report.post} color={C.blue} />
    <div style={{ flex: 1, minWidth: 110, padding: '12px 10px', borderRadius: 12, border: `1px solid ${C.line}`, textAlign: 'center', background: '#fff' }}>
      <div style={{ fontSize: 11, fontWeight: 700, color: C.muted, textTransform: 'uppercase', letterSpacing: 1 }}>Avance</div>
      {report.delta === null
        ? <div style={{ fontSize: 13, color: C.muted, marginTop: 8 }}>Necesita las dos pruebas</div>
        : <>
            <div style={{ fontSize: 28, fontWeight: 800, color: toneColor(report.avance?.tone), lineHeight: 1.2 }}>
              {report.delta > 0 ? '+' : ''}{report.delta} pts
            </div>
            <div style={{ fontSize: 12, color: C.muted }}>{report.avance?.text}</div>
          </>}
    </div>
  </div>
)

const PhaseDetail = ({ label, ph, compact, self }) => {
  if (!ph) return null
  return (
    <div style={{ marginTop: compact ? 12 : 20 }}>
      <div style={{ fontSize: compact ? 13 : 15, fontWeight: 800, color: C.ink, marginBottom: 8 }}>
        Prueba de {label} · {ph.correct}/{ph.total}
      </div>
      <div style={{ display: 'flex', flexDirection: 'column', gap: compact ? 6 : 10 }}>
        {ph.detail.map((d, i) => (
          <div key={d.id || i} style={{ padding: compact ? '7px 10px' : '10px 12px', borderRadius: 8, breakInside: 'avoid',
            borderLeft: `4px solid ${d.ok ? C.ok : C.bad}`, background: d.ok ? C.okBg : C.badBg }}>
            <div style={{ fontSize: compact ? 12 : 14, fontWeight: 700, color: C.ink, lineHeight: 1.4, whiteSpace: 'pre-line' }}>{i + 1}. {d.question}</div>
            <div style={{ fontSize: compact ? 11 : 13, color: C.sub, marginTop: 3, lineHeight: 1.4 }}>
              {d.ok ? '✅' : '❌'} {d.chosen === null ? 'Sin responder' : <>{self ? 'Respondiste' : 'Respondió'} <b>{LETTERS[d.chosen]}</b>. {d.options[d.chosen]}</>}
            </div>
            {!d.ok && (
              <div style={{ fontSize: compact ? 11 : 13, color: C.ok, marginTop: 2, lineHeight: 1.4 }}>
                Correcta: <b>{LETTERS[d.correct]}</b>. {d.options[d.correct]}
              </div>
            )}
          </div>
        ))}
      </div>
    </div>
  )
}

// compact: versión del PDF del tutor (una ficha por asistente). self: le habla
// al asistente ("Respondiste") en lugar de describirlo ("Respondió").
const PrePostReport = ({ report, compact = false, showHeader = true, self = false }) => (
  <div style={{ color: C.ink }}>
    {showHeader && (
      <div style={{ marginBottom: 12 }}>
        <div style={{ fontSize: compact ? 16 : 20, fontWeight: 800 }}>{report.nombre}</div>
        <div style={{ fontSize: 12, color: C.muted }}>{report.correo}</div>
      </div>
    )}
    <PrePostScores report={report} />
    <PhaseDetail label="entrada" ph={report.pre} compact={compact} self={self} />
    <PhaseDetail label="salida" ph={report.post} compact={compact} self={self} />
  </div>
)

export default PrePostReport
