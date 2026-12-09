// Prueba 0099 (cursos de TRAZA 360°) sobre PGlite: aplica tras 0096/0097, siembra
// dos cursos con entrada y salida DISTINTAS (7 + 7), es idempotente, las claves
// coinciden con el anexo del facilitador y un tutor crea un grupo con cada curso.
import { PGlite } from '@electric-sql/pglite';
import { pgcrypto } from '@electric-sql/pglite/contrib/pgcrypto';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const MIGS = path.resolve(HERE, '..', '..', 'supabase', 'migrations');
const read = (p) => fs.readFileSync(p, 'utf8');
let fallos = 0;
const esperar = (n, real, esp) => String(real) === String(esp) ? console.log(`  OK    ${n} = ${real}`) : (fallos++, console.log(`  FALLO ${n}: esperado ${esp}, obtenido ${real}`));

const db = await PGlite.create({ extensions: { pgcrypto } });
await db.exec(read(path.join(HERE, 'prelude.sql')));
await db.exec(read(path.join(HERE, 'prelude-curso.sql')));
await db.exec(`alter table public.courses add column parent_course_id uuid references public.courses(id);`);
for (const f of ['0096_productos.sql', '0097_capacitacion_ceinfes_prepost.sql']) await db.exec(read(path.join(MIGS, f)));
const MIG = path.join(MIGS, '0099_capacitacion_traza360.sql');
await db.exec(read(MIG));
await db.exec(read(MIG));
console.log('  OK    0099 aplica y es idempotente');

const rows = (await db.query(`select c.name, c.product_id, c.assessment_mode, m.challenge_data->>'phase' fase,
  m.challenge_data->'questions' qs
  from public.courses c join public.course_modules m on m.course_id = c.id
  where c.name like 'Capacitación TRAZA%' order by c.name, m."order"`)).rows;
esperar('módulos de los dos cursos', rows.length, 4);
esperar('7 preguntas en cada prueba', rows.map(r => r.qs.length).join(','), '7,7,7,7');
esperar('producto y modo', `${rows[0].product_id}/${rows[0].assessment_mode}`, 'capacitacion-ceinfes/prepost');
esperar('entrada ≠ salida', rows[0].qs[0].question !== rows[1].qs[0].question, true);
const claves = rows.map(r => r.qs.map(q => 'ABCD'[q.correct]).join('')).join(' ');
// Comercial (CE, CS) y Consultoría (KE, KS), del anexo del facilitador.
esperar('claves', claves, 'BDACBAD CADBDCA DBCADBC ACBDCAB');
esperar('toda pregunta con 4 opciones y justificación', rows.every(r => r.qs.every(q => q.options.length === 4 && q.explanation)), true);

const T = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
await db.exec(`insert into public.profiles (id, role) values ('${T}', 'instructor')`);
await db.exec(`set request.jwt.claims = '{"sub":"${T}","role":"authenticated"}'`);
for (const name of ['Capacitación TRAZA 360° — Comercial', 'Capacitación TRAZA 360° — Consultoría']) {
  const s = (await db.query(`select * from public.create_prepost_session((select id from public.courses where name = $1), 'Grupo')`, [name])).rows[0];
  esperar(`grupo de ${name}`, `${s.pre_questions.length}/${s.post_questions.length}`, '7/7');
}
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
