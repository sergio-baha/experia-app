// Prueba 0097 (Capacitación CEINFES: prueba de entrada y salida por QR) sobre
// PGlite: seed del curso, creación del grupo por el tutor, envío anónimo con
// calificación en el servidor, que la prueba no filtre la respuesta correcta,
// duplicados, fase cerrada e informe final. También RLS entre tutores.
import { PGlite } from '@electric-sql/pglite';
import { pgcrypto } from '@electric-sql/pglite/contrib/pgcrypto';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const MIGS = path.resolve(HERE, '..', '..', 'supabase', 'migrations');
const read = (p) => fs.readFileSync(p, 'utf8');
let fallos = 0;
const ok = (m) => console.log(`  OK    ${m}`);
const bad = (m) => { fallos++; console.log(`  FALLO ${m}`); };
const esperar = (n, real, esp) => String(real) === String(esp) ? ok(`${n} = ${real}`) : bad(`${n}: esperado ${esp}, obtenido ${real}`);

const db = await PGlite.create({ extensions: { pgcrypto } });
await db.exec(read(path.join(HERE, 'prelude.sql')));
await db.exec(read(path.join(HERE, 'prelude-curso.sql')));
await db.exec(`alter table public.courses add column parent_course_id uuid references public.courses(id);
  grant all on all tables in schema public to authenticated, anon;`);
await db.exec(read(path.join(MIGS, '0096_productos.sql')));

const A = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'; // tutor A
const B = 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb'; // tutor B
const S = 'cccccccc-cccc-cccc-cccc-cccccccccccc'; // estudiante con cuenta
await db.exec(`insert into public.profiles (id, role) values ('${A}', 'instructor'), ('${B}', 'instructor'), ('${S}', 'student');`);

console.log('\n=== APLICACIÓN ===');
const MIG = path.join(MIGS, '0097_capacitacion_ceinfes_prepost.sql');
try { const r = (await db.exec(read(MIG))).at(-1).rows; ok(`0097 aplica (${r.length} módulos)`); }
catch (e) { bad(`0097 falló: ${e.message}`); process.exit(1); }
try { await db.exec(read(MIG)); ok('0097 es idempotente'); } catch (e) { bad(`segunda corrida falló: ${e.message}`); }
await db.exec(`grant all on all tables in schema public to authenticated, anon;`);

const curso = (await db.query(`select id, product_id, assessment_mode from public.courses where name = 'Capacitación Uppie HSE'`)).rows;
esperar('un solo curso sembrado', curso.length, 1);
esperar('producto', curso[0].product_id, 'capacitacion-ceinfes');
const CID = curso[0].id;
esperar('módulos', (await db.query(`select count(*)::int n from public.course_modules where course_id = '${CID}'`)).rows[0].n, 2);

async function como(uid, fn, role = 'authenticated') {
  await db.exec('begin');
  await db.exec(`set local role ${role}`);
  await db.exec(`set local request.jwt.claims = '${uid ? `{"sub":"${uid}","role":"${role}"}` : '{}'}'`);
  try { return await fn(); } finally { await db.exec('rollback'); }
}
const q1 = async (sql, params) => (await db.query(sql, params)).rows[0];

console.log('\n=== CREAR GRUPO ===');
let estudiante = 'ok';
await como(S, async () => { try { await db.query(`select public.create_prepost_session($1, 'x')`, [CID]); } catch { estudiante = 'error'; } });
esperar('un estudiante NO crea grupos', estudiante, 'error');

// Se crea fuera de una transacción revertida para usarlo en el resto.
await db.exec(`set request.jwt.claims = '{"sub":"${A}","role":"authenticated"}'`);
const ses = await q1(`select * from public.create_prepost_session($1, 'Colegio Prueba — 7 dic')`, [CID]);
await db.exec(`reset request.jwt.claims`);
esperar('código de 6', ses.code.length, 6);
esperar('preguntas de entrada copiadas', ses.pre_questions.length, 5);
esperar('salida cerrada al crear', ses.post_open, false);

console.log('\n=== ASISTENTE SIN CUENTA ===');
await como(null, async () => {
  const t = (await q1(`select public.prepost_get_test($1, 'pre') t`, [ses.code.toLowerCase()])).t;
  esperar('lee la prueba con el código en minúsculas', t?.questions?.length, 5);
  esperar('la prueba NO trae la respuesta correcta', JSON.stringify(t).includes('"correct"'), false);
  esperar('entrada abierta', t.open, true);
  esperar('NO lee las tablas directo', (await db.query(`select * from public.prepost_responses`)).rows.length, 0);
}, 'anon');

const submit = (phase, nombre, correo, answers, code = ses.code) =>
  como(null, async () => (await q1(`select public.prepost_submit($1, $2, $3, $4, $5::jsonb) r`,
    [code, phase, nombre, correo, JSON.stringify(answers)])).r, 'anon');
// Hago que estos envíos persistan: como() revierte, así que los repito sin transacción.
const submitReal = async (phase, nombre, correo, answers) => {
  await db.exec('set role anon');
  try { return (await q1(`select public.prepost_submit($1, $2, $3, $4, $5::jsonb) r`, [ses.code, phase, nombre, correo, JSON.stringify(answers)])).r; }
  finally { await db.exec('reset role'); }
};

esperar('correo inválido', (await submit('pre', 'Ana Pérez', 'ana@', [1, 0, 2, 1, 1])).status, 'invalid');
esperar('faltan respuestas', (await submit('pre', 'Ana Pérez', 'ana@x.co', [1, 0])).status, 'invalid');
esperar('salida cerrada', (await submit('post', 'Ana Pérez', 'ana@x.co', [1, 1, 2, 0, 1])).status, 'closed');

// Ana: entrada 2/5 (acierta 1 y 2), Luis: entrada 5/5.
let r = await submitReal('pre', '  Ana   Pérez ', ' Ana@X.co ', [1, 0, 0, 0, 'x']);
esperar('entrada de Ana', r.status, 'ok');
esperar('la entrada NO devuelve informe', r.report, 'null');
esperar('calificada en el servidor', (await q1(`select correct from public.prepost_responses`)).correct, 2);
esperar('correo normalizado', (await q1(`select correo, nombre from public.prepost_participants`)).correo, 'ana@x.co');
esperar('nombre limpio', (await q1(`select nombre from public.prepost_participants`)).nombre, 'Ana Pérez');
esperar('respuesta no válida guardada como null', JSON.stringify((await q1(`select answers from public.prepost_responses`)).answers), '[1,0,0,0,null]');
esperar('repetir la entrada', (await submitReal('pre', 'Ana', 'ana@x.co', [1, 0, 2, 1, 1])).status, 'already');
await submitReal('pre', 'Luis Gómez', 'luis@x.co', [1, 0, 2, 1, 1]);

const look = await como(null, async () => (await q1(`select public.prepost_lookup($1, 'ANA@x.co') r`, [ses.code])).r, 'anon');
esperar('lookup encuentra a Ana', look.nombre, 'Ana Pérez');
esperar('lookup: ya hizo la entrada', look.has_pre, true);

await db.exec(`update public.prepost_sessions set post_open = true where id = '${ses.id}'`);
r = await submitReal('post', 'Ana P', 'ana@x.co', [1, 1, 2, 0, 1]);
esperar('salida de Ana', r.status, 'ok');
esperar('informe: entrada', r.report.pre.correct, 2);
esperar('informe: salida', r.report.post.correct, 5);
esperar('informe trae las respuestas correctas', r.report.post.questions[0].correct, 1);
esperar('la salida no cambia el nombre de la entrada', r.report.nombre, 'Ana Pérez');
r = await submitReal('post', 'Ana', 'ana@x.co', [0, 0, 0, 0, 0]);
esperar('repetir la salida devuelve el mismo informe', `${r.status}/${r.report.post.correct}`, 'already/5');
r = await submitReal('post', 'Sin Entrada', 'nuevo@x.co', [1, 1, 2, 0, 0]);
esperar('salida sin entrada', `${r.status}/${r.report.pre}`, 'ok/null');

console.log('\n=== RLS ENTRE TUTORES ===');
await como(A, async () => {
  esperar('A ve su grupo', (await db.query(`select id from public.prepost_sessions`)).rows.length, 1);
  esperar('A ve las respuestas', (await db.query(`select id from public.prepost_responses`)).rows.length, 4);
  esperar('A abre/cierra fases', (await db.query(`update public.prepost_sessions set pre_open = false where id = '${ses.id}' returning id`)).rows.length, 1);
});
await como(B, async () => {
  esperar('B NO ve el grupo de A', (await db.query(`select id from public.prepost_sessions`)).rows.length, 0);
  esperar('B NO ve sus asistentes', (await db.query(`select id from public.prepost_participants`)).rows.length, 0);
  esperar('B NO cierra el grupo de A', (await db.query(`update public.prepost_sessions set post_open = false where id = '${ses.id}' returning id`)).rows.length, 0);
});

await db.exec(`update public.prepost_sessions set closed_at = now() where id = '${ses.id}'`);
esperar('grupo cerrado no recibe', (await submit('post', 'Tarde', 'tarde@x.co', [1, 1, 1, 1, 1])).status, 'closed');
esperar('código inexistente', (await submit('pre', 'X Y Z', 'x@x.co', [1], 'ZZZZZZ')).status, 'not_found');

console.log('\n=== BORRAR GRUPO ===');
await como(B, async () => {
  esperar('B NO borra el grupo de A', (await db.query(`delete from public.prepost_sessions where id = '${ses.id}' returning id`)).rows.length, 0);
});
await como(A, async () => {
  esperar('A borra su grupo', (await db.query(`delete from public.prepost_sessions where id = '${ses.id}' returning id`)).rows.length, 1);
  esperar('se van los asistentes', (await db.query(`select id from public.prepost_participants where session_id = '${ses.id}'`)).rows.length, 0);
  esperar('se van las respuestas', (await db.query(`select id from public.prepost_responses where session_id = '${ses.id}'`)).rows.length, 0);
});

console.log(fallos ?`\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
