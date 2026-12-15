// Prueba 0105 (Timy: Comercial y Consultoría) sobre PGlite: aplica tras 0096/0097, siembra
// dos cursos con entrada y salida distintas (7 + 7), da acceso a la tutora, es idempotente, las claves
// coinciden con la tabla del facilitador y un tutor crea un grupo con cada uno.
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
await db.exec(`alter table public.courses add column parent_course_id uuid references public.courses(id);
  alter table public.profiles add column email text;
  create table public.user_courses (user_id uuid, course_id uuid, is_active boolean, primary key (user_id, course_id));
  insert into public.profiles (id, role, email) values ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'instructor', 'Julian.Bedoya@ceinfes.com');`);
for (const f of ['0096_productos.sql', '0097_capacitacion_ceinfes_prepost.sql']) await db.exec(read(path.join(MIGS, f)));
const MIG = path.join(MIGS, '0105_capacitacion_timy.sql');
await db.exec(read(MIG));
await db.exec(read(MIG));
console.log('  OK    0105 aplica y es idempotente');

const rows = (await db.query(`select c.name, c.product_id, c.assessment_mode, m.challenge_data->>'phase' fase,
  m.challenge_data->'questions' qs
  from public.courses c join public.course_modules m on m.course_id = c.id
  where c.name like 'Capacitación Timy —%' order by c.name, m."order"`)).rows;
esperar('módulos de los dos cursos', rows.length, 4);
esperar('7 preguntas en cada prueba', rows.map(r => r.qs.length).join(','), '7,7,7,7');
esperar('producto y modo', `${rows[0].product_id}/${rows[0].assessment_mode}`, 'capacitacion-ceinfes/prepost');
esperar('entrada ≠ salida', rows[0].qs[0].question !== rows[1].qs[0].question, true);
const claves = rows.map(r => r.qs.map(q => 'ABCD'[q.correct]).join('')).join(' ');
// Anexo del facilitador del Word.
esperar('claves', claves, 'BDACABD CADBCDA DBCABAC ACBDCDB');
esperar('toda pregunta con 4 opciones', rows.every(r => r.qs.every(q => q.options.length === 4)), true);

const T = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
await db.exec(`insert into public.profiles (id, role) values ('${T}', 'instructor')`);
await db.exec(`set request.jwt.claims = '{"sub":"${T}","role":"authenticated"}'`);
for (const name of ['Capacitación Timy — Comercial', 'Capacitación Timy — Consultoría']) {
  const s = (await db.query(`select * from public.create_prepost_session((select id from public.courses where name = $1), 'Grupo')`, [name])).rows[0];
  esperar(`grupo de ${name}`, `${s.pre_questions.length}/${s.post_questions.length}`, '7/7');
}
const acc = (await db.query(`select count(*)::int n from public.user_courses uc join public.courses c on c.id = uc.course_id where uc.user_id = 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb' and uc.is_active and c.name like 'Capacitación Timy —%'`)).rows[0].n;
esperar('acceso del tutor a los dos cursos (sin duplicar)', acc, 2);
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
