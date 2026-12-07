// Prueba 0098 (cursos de MAPA) sobre PGlite: aplica tras 0096/0097, siembra los
// dos cursos con las mismas preguntas en entrada y salida, es idempotente y un
// tutor puede crear un grupo con cada curso.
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
const MIG = path.join(MIGS, '0098_capacitacion_mapa.sql');
await db.exec(read(MIG));
await db.exec(read(MIG));
console.log('  OK    0098 aplica y es idempotente');

const rows = (await db.query(`select c.name, c.product_id, m.challenge_data->>'phase' fase,
  jsonb_array_length(m.challenge_data->'questions') n, m.challenge_data->'questions' qs
  from public.courses c join public.course_modules m on m.course_id = c.id
  where c.name like 'Capacitación MAPA%' order by c.name, m."order"`)).rows;
esperar('módulos de los dos cursos', rows.length, 4);
esperar('Consultores entrada', rows[0].n, 16);
esperar('Ejecutivos salida', rows[3].n, 15);
esperar('entrada = salida (Ejecutivos)', JSON.stringify(rows[2].qs) === JSON.stringify(rows[3].qs), true);
esperar('producto', rows[0].product_id, 'capacitacion-ceinfes');
esperar('toda pregunta con clave 0–3', rows.every(r => r.qs.every(q => q.correct >= 0 && q.correct <= 3 && q.options.length === 4)), true);

const T = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
await db.exec(`insert into public.profiles (id, role) values ('${T}', 'instructor')`);
await db.exec(`set request.jwt.claims = '{"sub":"${T}","role":"authenticated"}'`);
for (const name of ['Capacitación MAPA — Consultores', 'Capacitación MAPA — Ejecutivos comerciales']) {
  const s = (await db.query(`select * from public.create_prepost_session((select id from public.courses where name = $1), 'Grupo')`, [name])).rows[0];
  esperar(`grupo de ${name}`, s.pre_questions.length === s.post_questions.length, true);
}
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
