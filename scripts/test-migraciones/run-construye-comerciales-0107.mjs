// Prueba 0107 (GenIA Construye — Comerciales) sobre PGlite: aplica tras 0096/0097, es
// idempotente, las claves coinciden con el Word y un tutor crea un grupo con el curso.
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
  insert into public.profiles (id, role, email) values
    ('b0000000-0000-0000-0000-000000000001', 'instructor', 'andrea.albornoz2@ceinfes.com'),
    ('b0000000-0000-0000-0000-000000000002', 'instructor', 'Yeimy.Bustos2@ceinfes.com'),
    ('b0000000-0000-0000-0000-000000000003', 'instructor', 'otra@ceinfes.com');`);
for (const f of ['0096_productos.sql', '0097_capacitacion_ceinfes_prepost.sql']) await db.exec(read(path.join(MIGS, f)));
const MIG = path.join(MIGS, '0107_capacitacion_genia_construye_comerciales.sql');
await db.exec(read(MIG));
await db.exec(read(MIG));
console.log('  OK    0107 aplica y es idempotente');

const NOMBRE = 'Capacitación GenIA Construye — Comerciales';
const rows = (await db.query(`select c.product_id, c.assessment_mode, m.challenge_data->>'phase' fase, m.challenge_data->'questions' qs
  from public.courses c join public.course_modules m on m.course_id = c.id
  where c.name = $1 order by m."order"`, [NOMBRE])).rows;
esperar('cursos con ese nombre', (await db.query(`select count(*)::int n from public.courses where name = $1`, [NOMBRE])).rows[0].n, 1);
esperar('fases', rows.map(r => r.fase).join(','), 'pre,post');
esperar('preguntas por prueba', rows.map(r => r.qs.length).join(','), '10,10');
esperar('producto y modo', rows.every(r => r.product_id === 'capacitacion-ceinfes' && r.assessment_mode === 'prepost'), true);
esperar('claves', rows.map(r => r.qs.map(q => 'ABCD'[q.correct]).join('')).join(' '), 'CCDACBDACB CBDACBDACB');
esperar('toda pregunta con 4 opciones', rows.every(r => r.qs.every(q => q.options.length === 4)), true);
esperar('errata corregida', rows[0].qs[8].question.includes('recursos impresos mencionados'), true);

const T = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
await db.exec(`insert into public.profiles (id, role) values ('${T}', 'instructor')`);
await db.exec(`set request.jwt.claims = '{"sub":"${T}","role":"authenticated"}'`);
const s = (await db.query(`select * from public.create_prepost_session((select id from public.courses where name = $1), 'Grupo')`, [NOMBRE])).rows[0];
esperar('grupo', `${s.pre_questions.length}/${s.post_questions.length}`, '10/10');
const acc = (await db.query(`select string_agg(p.email, ',' order by lower(p.email)) q from public.user_courses uc
  join public.profiles p on p.id = uc.user_id where uc.is_active`)).rows[0].q;
esperar('tutoras', acc, 'andrea.albornoz2@ceinfes.com,Yeimy.Bustos2@ceinfes.com');
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
