// Prueba 0096 (productos) sobre PGlite: tabla + seed, clasificación inicial de
// los cursos base, herencia en las copias por colegio y propagación al cambiar
// el producto del curso base. Idempotente.
import { PGlite } from '@electric-sql/pglite';
import { pgcrypto } from '@electric-sql/pglite/contrib/pgcrypto';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const MIG = path.resolve(HERE, '..', '..', 'supabase', 'migrations', '0096_productos.sql');
const read = (p) => fs.readFileSync(p, 'utf8');
let fallos = 0;
const ok = (m) => console.log(`  OK    ${m}`);
const bad = (m) => { fallos++; console.log(`  FALLO ${m}`); };
const esperar = (n, real, esp) => String(real) === String(esp) ? ok(`${n} = ${real}`) : bad(`${n}: esperado ${esp}, obtenido ${real}`);

const db = await PGlite.create({ extensions: { pgcrypto } });
await db.exec(read(path.join(HERE, 'prelude.sql')));
await db.exec(read(path.join(HERE, 'prelude-curso.sql')));
await db.exec(`alter table public.courses add column parent_course_id uuid references public.courses(id);`);

const id = (n) => `00000000-0000-0000-0000-${String(n).padStart(12, '0')}`;
await db.exec(`insert into public.courses (id, name, theme, parent_course_id) values
  ('${id(1)}', 'Sala de Escape - Matemáticas', 'escape-room', null),
  ('${id(2)}', 'Diseño Centrado en la Experiencia', null, null),
  ('${id(3)}', 'Curso DCE avanzado', null, null),
  ('${id(4)}', 'Ecosistema Digital IA — MOOC para docentes', null, null),
  ('${id(5)}', 'GenIA Construye', null, null),
  ('${id(6)}', 'Sala de Escape — copia colegio', 'escape-room', '${id(1)}'),
  ('${id(7)}', 'Indecente', null, null);`);

const prod = async (n) => (await db.query(`select product_id from public.courses where id = '${id(n)}'`)).rows[0].product_id;

console.log('\n=== APLICACIÓN ===');
try { await db.exec(read(MIG)); ok('0096 aplica'); }
catch (e) { bad(`0096 falló: ${e.message}`); process.exit(1); }
try { await db.exec(read(MIG)); ok('0096 es idempotente'); } catch (e) { bad(`segunda corrida falló: ${e.message}`); }

console.log('\n=== SEED Y CLASIFICACIÓN ===');
esperar('productos sembrados', (await db.query('select count(*)::int n from public.products')).rows[0].n, 3);
esperar('curso con tema → semana', await prod(1), 'semana-capacitacion');
esperar('Diseño Centrado → docente', await prod(2), 'capacitacion-docente');
esperar('"DCE" como palabra → docente', await prod(3), 'capacitacion-docente');
esperar('MOOC → genia', await prod(4), 'genia');
esperar('GenIA → genia', await prod(5), 'genia');
esperar('"Indecente" no se toma por DCE', await prod(7), 'genia');
esperar('copia por colegio sigue al base', await prod(6), 'semana-capacitacion');

console.log('\n=== HERENCIA Y PROPAGACIÓN ===');
await db.exec(`insert into public.courses (id, name, parent_course_id, product_id) values ('${id(8)}', 'Copia nueva', '${id(2)}', 'genia')`);
esperar('copia nueva hereda del base (ignora lo enviado)', await prod(8), 'capacitacion-docente');
await db.exec(`update public.courses set product_id = 'genia' where id = '${id(1)}'`);
esperar('cambio en el base → base', await prod(1), 'genia');
esperar('cambio en el base → copia', await prod(6), 'genia');
await db.exec(`update public.courses set product_id = 'capacitacion-docente' where id = '${id(6)}'`);
esperar('editar la copia a mano no la separa del base', await prod(6), 'genia');
await db.exec(`update public.courses set product_id = null where id = '${id(5)}'`);
await db.exec(read(MIG));
esperar('un curso desclasificado a mano se reclasifica al correr de nuevo', await prod(5), 'genia');
await db.exec(`delete from public.products where id = 'capacitacion-docente'`);
esperar('borrar un producto deja el curso sin producto', await prod(2), 'null');

console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
