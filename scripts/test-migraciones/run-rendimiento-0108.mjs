// Prueba 0108 (parte 1: auth.uid() → (select auth.uid()) en las políticas) sobre PGlite.
// Comprueba que reescribe USING, WITH CHECK y ambos, no envuelve dos veces lo ya
// envuelto, es idempotente y que las políticas siguen filtrando igual.
import { PGlite } from '@electric-sql/pglite';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const SQL = fs.readFileSync(path.resolve(HERE, '..', '..', 'supabase', 'migrations', '0108_rendimiento_rls_indices.sql'), 'utf8');
const parte1 = SQL.slice(SQL.indexOf('do $$'), SQL.indexOf('-- ── 2.'));
let fallos = 0;
const esperar = (n, real, esp) => String(real) === String(esp) ? console.log(`  OK    ${n}`) : (fallos++, console.log(`  FALLO ${n}: esperado ${esp}, obtenido ${real}`));

const db = await PGlite.create();
await db.exec(`
  create schema auth;
  create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('app.uid', true), '')::uuid $$;
  create role usuario;
  create table public.notas (id serial primary key, dueno uuid, txt text);
  alter table public.notas enable row level security;
  grant all on public.notas to usuario; grant usage on sequence public.notas_id_seq to usuario;
  create policy leer on public.notas for select using (dueno = auth.uid() or auth.uid() is null and false);
  create policy crear on public.notas for insert with check (dueno = auth.uid());
  create policy editar on public.notas for update using (dueno = auth.uid()) with check (dueno = auth.uid());
  create policy ya on public.notas for delete using (dueno = (select auth.uid()));
  create policy sin_auth on public.notas for select using (txt = 'publica');
  insert into public.notas (dueno, txt) values ('00000000-0000-0000-0000-00000000000a', 'mia'), ('00000000-0000-0000-0000-00000000000b', 'otra'), (null, 'publica');`);

const politicas = async () => (await db.query(`select policyname p, cmd, roles::text r, qual q, with_check w from pg_policies where tablename = 'notas' order by 1`)).rows;
const antes = await politicas();
await db.exec(parte1);
const despues = await politicas();
await db.exec(parte1);
const otraVez = await politicas();

const sinEnvolver = despues.filter(x => (`${x.q ?? ''} ${x.w ?? ''}`).replace(/\( SELECT auth\.uid\(\) AS uid\)/g, '').includes('auth.uid()'));
esperar('ninguna política queda con auth.uid() sin envolver', sinEnvolver.length, 0);
esperar('no envuelve dos veces', despues.some(x => (`${x.q} ${x.w}`).includes('SELECT ( SELECT')), false);
esperar('idempotente', JSON.stringify(otraVez), JSON.stringify(despues));
esperar('mismos nombres, comandos y roles', JSON.stringify(despues.map(x => [x.p, x.cmd, x.r])), JSON.stringify(antes.map(x => [x.p, x.cmd, x.r])));
esperar('insert conserva solo WITH CHECK', despues.find(x => x.p === 'crear').q, null);
esperar('la política sin auth.uid() no cambia', despues.find(x => x.p === 'sin_auth').q, antes.find(x => x.p === 'sin_auth').q);

await db.exec(`set role usuario; set app.uid = '00000000-0000-0000-0000-00000000000a';`);
esperar('sigue filtrando: ve la suya y la pública', (await db.query(`select string_agg(txt, ',' order by txt) t from public.notas`)).rows[0].t, 'mia,publica');
let bloqueado = false;
try { await db.exec(`insert into public.notas (dueno, txt) values ('00000000-0000-0000-0000-00000000000b', 'x')`); } catch { bloqueado = true; }
esperar('sigue bloqueando insertar a nombre de otro', bloqueado, true);
console.log(fallos ? `\n${fallos} FALLO(S)` : '\nTodo OK');
process.exit(fallos ? 1 : 0);
