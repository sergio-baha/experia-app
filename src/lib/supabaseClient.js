import { createClient } from '@supabase/supabase-js'

// La sesión se guarda en sessionStorage (no localStorage): así NO sobrevive al
// cierre del navegador/pestaña. Al reabrir la plataforma no hay sesión que
// restaurar y el usuario debe iniciar sesión de nuevo. El cierre por
// inactividad de 30 min (idleTimeout.js) sigue aplicando dentro de la pestaña.
// Fallback a localStorage por si sessionStorage no está disponible.
const authStorage =
  typeof window !== 'undefined' && window.sessionStorage
    ? window.sessionStorage
    : undefined

export const supabase = createClient(
  import.meta.env.VITE_SUPABASE_URL,
  import.meta.env.VITE_SUPABASE_ANON_KEY,
  {
    auth: {
      storage: authStorage,
      persistSession: true,
      autoRefreshToken: true,
    },
    // Latido del realtime en un Web Worker (dic 2026): en una pestaña en
    // segundo plano el navegador frena los temporizadores, el latido no salía
    // y el servidor cortaba la conexión — los avisos de la clase en vivo que
    // llegaban en ese rato se perdían.
    realtime: { worker: true },
  }
)
