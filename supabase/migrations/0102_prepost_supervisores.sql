-- 0102 · Capacitación CEINFES: supervisoras de grupos (dic 2026)
--
-- Hasta ahora un tutor solo veía los grupos que él mismo creaba (0097). Con esta
-- tabla, una persona puede VER (sin manejar) los grupos de otro tutor: el avance,
-- los asistentes y el informe en PDF, incluidos los grupos que ese tutor cree
-- después. No puede abrir/cerrar pruebas, cerrar ni borrar el grupo, ni quitar
-- asistentes: eso sigue siendo solo del tutor dueño y del admin.
--
-- Primer uso: Yeimy Katherine Bustos (yeimy.bustos2@ceinfes.com) ve los grupos de
-- Paola Andrea Albornoz (andrea.albornoz2@ceinfes.com).
--
-- Requiere 0097. Idempotente. Ejecutar manual en el SQL Editor.

create table if not exists public.prepost_supervisors (
  supervisor_id uuid not null references public.profiles(id) on delete cascade,
  tutor_id      uuid not null references public.profiles(id) on delete cascade,
  created_at    timestamptz not null default now(),
  primary key (supervisor_id, tutor_id),
  check (supervisor_id <> tutor_id)
);

alter table public.prepost_supervisors enable row level security;
drop policy if exists prepost_supervisors_read on public.prepost_supervisors;
create policy prepost_supervisors_read on public.prepost_supervisors for select to authenticated
  using (supervisor_id = auth.uid() or tutor_id = auth.uid() or public.is_admin());
drop policy if exists prepost_supervisors_admin on public.prepost_supervisors;
create policy prepost_supervisors_admin on public.prepost_supervisors for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- ¿Puede esta persona VER el grupo? El dueño, el admin o quien supervisa al dueño.
create or replace function public.prepost_can_view(p_session uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select public.is_admin() or exists (
    select 1 from public.prepost_sessions s
     where s.id = p_session
       and (s.tutor_id = auth.uid()
            or exists (select 1 from public.prepost_supervisors v
                        where v.supervisor_id = auth.uid() and v.tutor_id = s.tutor_id)));
$$;

-- Solo lectura para la supervisora: una policy de SELECT aparte. La de 0097
-- (for all, dueño o admin) sigue siendo la única que deja cambiar o borrar.
drop policy if exists prepost_sessions_supervisor on public.prepost_sessions;
create policy prepost_sessions_supervisor on public.prepost_sessions for select to authenticated
  using (exists (select 1 from public.prepost_supervisors v
                  where v.supervisor_id = auth.uid() and v.tutor_id = prepost_sessions.tutor_id));

drop policy if exists prepost_participants_owner on public.prepost_participants;
create policy prepost_participants_owner on public.prepost_participants for select to authenticated
  using (public.prepost_can_view(session_id));

drop policy if exists prepost_responses_owner on public.prepost_responses;
create policy prepost_responses_owner on public.prepost_responses for select to authenticated
  using (public.prepost_can_view(session_id));

-- El panel muestra de quién es cada grupo ajeno: nombre del tutor, sin abrir
-- la lectura de profiles (un tutor puede supervisar a alguien de otro colegio).
create or replace function public.prepost_tutor_names()
returns table (tutor_id uuid, name text) language sql stable security definer set search_path = public as $$
  select p.id, p.name from public.profiles p
   where p.id in (select v.tutor_id from public.prepost_supervisors v where v.supervisor_id = auth.uid())
      or (public.is_admin() and p.id in (select s.tutor_id from public.prepost_sessions s));
$$;
grant execute on function public.prepost_tutor_names() to authenticated;

-- Primer uso: Katherine ve los grupos de Andrea Albornoz.
insert into public.prepost_supervisors (supervisor_id, tutor_id)
select k.id, a.id
  from public.profiles k, public.profiles a
 where lower(k.email) = 'yeimy.bustos2@ceinfes.com'
   and lower(a.email) = 'andrea.albornoz2@ceinfes.com'
on conflict do nothing;

-- Verificación
select k.name as supervisora, a.name as ve_los_grupos_de
  from public.prepost_supervisors v
  join public.profiles k on k.id = v.supervisor_id
  join public.profiles a on a.id = v.tutor_id;
