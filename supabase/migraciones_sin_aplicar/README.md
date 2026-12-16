# Migraciones que NO se aplican

Están escritas y probadas, pero se decidió **no aplicarlas** en producción (16/12/2026).
Se sacaron de `supabase/migrations/` para que `npx supabase db push --remote` no las corra.

| Migración | Qué hace | Por qué no |
|---|---|---|
| `0058_bucket_corpus_normativo.sql` | Bucket privado `corpus-normativo` | Agente de planes de estudio en pausa (`Experia-Agente-Planes-Estudio.md`) |
| `0059_efectividad_conteos_no_superan_total.sql` | Regla de conteos en `clone_effectiveness` | Piloto clon temporal; no se aplica |

Para aplicar una más adelante: devolverla a `supabase/migrations/` (mismo nombre) y correr
`npx supabase db push --remote`.
