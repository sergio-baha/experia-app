// Prueba 0106 (GenIA Construye — Consultores y Martes de Prueba Gold — Comerciales) sobre
// PGlite: aplica tras 0096/0097, es idempotente, las claves coinciden con el Word y un
// tutor crea un grupo con cada curso.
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
  create function public.noop_guard() returns trigger language plpgsql as 'begin return new; end';
  create trigger trg_guard_profile_privileged before update on public.profiles for each row execute function public.noop_guard();
  insert into public.profiles (id, role, email) values
    ('b0000000-0000-0000-0000-000000000001', 'instructor', 'andrea.albornoz2@ceinfes.com'),
    ('b0000000-0000-0000-0000-000000000002', 'instructor', 'Yeimy.Bustos2@ceinfes.com'),
    ('b0000000-0000-0000-0000-000000000003', 'student',    'maria.munoz@ceinfes.com'),
    ('b0000000-0000-0000-0000-000000000004', 'student',    'otra@ceinfes.com');`);
for (const f of ['0096_productos.sql', '0097_capacitacion_ceinfes_prepost.sql']) await db.exec(read(path.join(MIGS, f)));
const MIG = path.join(MIGS, '0106_capacitacion_genia_construye_martes_prueba.sql');
await db.exec(read(MIG));
await db.exec(read(MIG));
console.log('  OK    0106 aplica y es idempotente');

const NOMBRES = ['Capacitación GenIA Construye — Consultores', 'Capacitación Martes de Prueba Gold — Comerciales'];
const rows = (await db.query(`select c.name, c.product_id, c.assessment_mode, m.challenge_data->'questions' qs
  from public.courses c join public.course_modules m on m.course_id = c.id
  where c.name = any($1) order by c.name, m."order"`, [NOMBRES])).rows;
esperar('módulos de los dos cursos', rows.length, 4);
esperar('preguntas por prueba', rows.map(r => r.qs.length).join(','), '10,10,5,5');
esperar('producto y modo', rows.every(r => r.product_id === 'capacitacion-ceinfes' && r.assessment_mode === 'prepost'), true);
esperar('claves', rows.map(r => r.qs.map(q => 'ABCD'[q.correct]).join('')).join(' '), 'BADCBACDBA DBACBDDCAB CBBDD CBCBD');
esperar('toda pregunta con 4 opciones', rows.every(r => r.qs.every(q => q.options.length === 4)), true);

const T = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';
await db.exec(`insert into public.profiles (id, role) values ('${T}', 'instructor')`);
await db.exec(`set request.jwt.claims = '{"sub":"${T}","role":"authenticated"}'`);
for (const [name, n] of [[NOMBRES[0], '10/10'], [NOMBRES[1], '5/5']]) {
  const s = (await db.query(`select * from public.create_prepost_session((select id from public.courses where name = $1), 'Grupo')`, [name])).rows[0];
  esperar(`grupo de ${name}`, `${s.pre_questions.length}/${s.post_questions.length}`, n);
}
const acc = (await db.query(`select c.name, string_agg(p.email || ':' || p.role, ',' order by lower(p.email)) quien
  from public.user_courses uc join public.profiles p on p.id = uc.user_id join public.courses c on c.id = uc.course_id
  where uc.is_active group by c.name order by c.name`)).rows.map(r => `${r.name} → ${r.quien}`).join(' | ');
esperar('tutores', acc, 'Capacitación GenIA Construye — Consultores → andrea.albornoz2@ceinfes.com:instructor,Yeimy.Bustos2@ceinfes.com:instructor | Capacitación Martes de Prueba Gold — Comerciales → maria.munoz@ceinfes.com:instructor');
esperar('la otra cuenta sigue de estudiante', (await db.query(`select role from public.profiles where email = 'otra@ceinfes.com'`)).rows[0].role, 'student');
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
