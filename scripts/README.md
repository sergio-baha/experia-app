# scripts/

Herramientas que se corren a mano. Nada de esta carpeta llega a la plataforma.

| Carpeta / archivo | Qué hay |
|---|---|
| `sql/operacion/` | Scripts **reutilizables** para el SQL Editor: cerrar una sesión o clase en vivo colgada, diagnosticar "la ruta no aparece", montar/limpiar la prueba de carga, el colegio de demo y el registro del historial de migraciones. |
| `sql/asignaciones/` | Scripts **de una sola vez** que dieron acceso a cursos o crearon/ajustaron cuentas. Ya corridos: se guardan como registro. |
| `sql/correcciones/` | Scripts **de una sola vez** que corrigieron contenido ya publicado (preguntas, rutas, candados). Ya corridos: se guardan como registro. |
| `test-migraciones/` | Prueba de cada migración sobre PGlite (`node scripts/test-migraciones/run-….mjs`). |
| `banco-preguntas/`, `build-*.mjs` | Generadores del banco de preguntas, rondas, rejillas, bitácora y temas (ver CLAUDE.md §14–15). |
| `stress-live.mjs`, `stress-test.js` | Pruebas de carga. Escriben en la base: usar un curso de prueba. |
| `data/` | Insumos de los generadores. Los que traen datos de alumnos están en `.gitignore`. |

Los `.sql` sueltos en esta carpeta (`grupos_*.sql`, `crear_tutor_zcs.sql`…) llevan datos personales y
**no se versionan** (`.gitignore`).

Regla para lo nuevo: un cambio de esquema o de contenido que deba quedar en la base va como
**migración** en `supabase/migrations/`; un ajuste puntual de cuentas o accesos va en
`sql/asignaciones/`, y una corrección puntual de contenido en `sql/correcciones/`.
