// Prueba 0102 (Capacitación CEINFES: supervisoras) sobre PGlite: la supervisora
// ve los grupos, asistentes y respuestas del tutor que supervisa (incluido un
// grupo creado después), no los de otros tutores, y no puede cambiar, cerrar ni
// borrar nada. El tutor supervisado sigue igual.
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
  alter table public.profiles add column email text, add column name text;`);
for (const f of ['0096_productos.sql', '0097_capacitacion_ceinfes_prepost.sql']) await db.exec(read(path.join(MIGS, f)));

const K = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'; // Katherine (supervisora)
const A = 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb'; // Andrea (supervisada)
const J = 'cccccccc-cccc-cccc-cccc-cccccccccccc'; // otro tutor
await db.exec(`insert into public.profiles (id, role, email, name) values
  ('${K}', 'instructor', 'yeimy.bustos2@ceinfes.com', 'Katherine'),
  ('${A}', 'instructor', 'andrea.albornoz2@ceinfes.com', 'Andrea'),
  ('${J}', 'instructor', 'julian@x.com', 'Julián');`);
const CID = (await db.query(`select id from public.courses where name = 'Capacitación Uppie HSE'`)).rows[0].id;
const grupo = async (tutor, titulo) => (await db.query(
  `insert into public.prepost_sessions (code, course_id, tutor_id, title) values (upper(substr(md5(random()::text), 1, 6)), $1, $2, $3) returning id`,
  [CID, tutor, titulo])).rows[0].id;
const GA = await grupo(A, 'De Andrea');
await grupo(J, 'De Julián');
const P = (await db.query(`insert into public.prepost_participants (session_id, nombre, correo) values ($1, 'Ana', 'ana@x.com') returning id`, [GA])).rows[0].id;
await db.query(`insert into public.prepost_responses (session_id, participant_id, phase, answers, correct, total) values ($1, $2, 'pre', '[0]', 1, 5)`, [GA, P]);

const MIG = path.join(MIGS, '0102_prepost_supervisores.sql');
const r = (await db.exec(read(MIG))).at(-1).rows;
await db.exec(read(MIG));
esperar('0102 aplica, es idempotente y enlaza a Katherine con Andrea', r.map(x => `${x.supervisora}>${x.ve_los_grupos_de}`).join(','), 'Katherine>Andrea');
await db.exec(`grant all on all tables in schema public to authenticated, anon;`);
const GA2 = await grupo(A, 'De Andrea, nuevo');

async function como(uid, fn) {
  await db.exec('begin');
  await db.exec(`set local role authenticated`);
  await db.exec(`set local request.jwt.claims = '{"sub":"${uid}","role":"authenticated"}'`);
  try { return await fn(); } finally { await db.exec('rollback'); }
}
const q = async (sql, p) => (await db.query(sql, p)).rows;

await como(K, async () => {
  esperar('Katherine ve los grupos de Andrea (también el nuevo), no los de Julián',
    (await q(`select title from public.prepost_sessions order by title`)).map(x => x.title).join(' | '), 'De Andrea | De Andrea, nuevo');
  esperar('ve los asistentes', (await q(`select count(*)::int n from public.prepost_participants where session_id = $1`, [GA]))[0].n, 1);
  esperar('ve las respuestas', (await q(`select count(*)::int n from public.prepost_responses where session_id = $1`, [GA]))[0].n, 1);
  esperar('no puede abrir/cerrar pruebas', (await q(`update public.prepost_sessions set post_open = true where id = $1 returning id`, [GA2])).length, 0);
  esperar('no puede borrar el grupo', (await q(`delete from public.prepost_sessions where id = $1 returning id`, [GA])).length, 0);
  esperar('no puede quitar asistentes', (await q(`delete from public.prepost_participants where id = $1 returning id`, [P])).length, 0);
  esperar('nombres de tutores', (await q(`select name from public.prepost_tutor_names()`)).map(x => x.name).join(','), 'Andrea');
  let err = 'no';
  try { await q(`insert into public.prepost_supervisors (supervisor_id, tutor_id) values ($1, $2)`, [K, J]); } catch { err = 'sí'; }
  esperar('no puede darse más supervisiones', err, 'sí');
});
await como(A, async () => {
  esperar('Andrea sigue viendo solo los suyos', (await q(`select count(*)::int n from public.prepost_sessions`))[0].n, 2);
  esperar('Andrea sigue manejando su grupo', (await q(`update public.prepost_sessions set post_open = true where id = $1 returning id`, [GA2])).length, 1);
});
await como(J, async () => {
  esperar('Julián no ve los de Andrea', (await q(`select count(*)::int n from public.prepost_sessions`))[0].n, 1);
  esperar('ni sus asistentes', (await q(`select count(*)::int n from public.prepost_participants`))[0].n, 0);
});
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
