-- 0108 · Rendimiento de la base (dic 2026). Sin cambios de comportamiento.
--
-- Atiende tres avisos del asesor de rendimiento de Supabase:
--
--   1. auth_rls_initplan (57 políticas): las políticas que llaman auth.uid() lo
--      recalculan en CADA fila. Envolverlo en (select auth.uid()) hace que
--      Postgres lo calcule una vez por consulta. El resultado es idéntico: auth.uid()
--      solo lee el usuario de la sesión, que no cambia dentro de una consulta.
--      Se hace con ALTER POLICY, que conserva el nombre, la tabla, el comando y los
--      roles de cada política; solo cambia el texto de USING / WITH CHECK.
--   2. duplicate_index (3): tres índices idénticos a otro de la misma tabla. Se
--      borra el duplicado que el asesor marca como no usado y queda el otro.
--   3. unindexed_foreign_keys (39): claves foráneas sin índice. Se crean.
--      Solo agrega índices: no cambia ningún dato ni ninguna regla.
--
-- No toca: las políticas con varias reglas permisivas (unificarlas sí podría
-- cambiar quién ve qué) ni los índices sin uso (pueden servir a consultas raras).
--
-- Idempotente: correrla dos veces no cambia nada. Ejecutar en el SQL Editor.

-- ── 1. auth.uid() → (select auth.uid()) ───────────────────────────────────────
do $$
declare
  r record;
  q text;
  w text;
  n int := 0;
  -- normaliza lo ya envuelto (Postgres lo guarda como "( SELECT auth.uid() AS uid)")
  -- y luego envuelve todo: así no se envuelve dos veces.
  envolver constant text := 'auth\.uid\(\)';
begin
  set local search_path = public;
  for r in
    select tablename, policyname, qual, with_check
      from pg_policies
     where schemaname = 'public'
       and (coalesce(qual, '') || ' ' || coalesce(with_check, '')) ~ envolver
  loop
    q := regexp_replace(regexp_replace(r.qual, '\( SELECT auth\.uid\(\) AS uid\)', 'auth.uid()', 'g'),
                        envolver, '(select auth.uid())', 'g');
    w := regexp_replace(regexp_replace(r.with_check, '\( SELECT auth\.uid\(\) AS uid\)', 'auth.uid()', 'g'),
                        envolver, '(select auth.uid())', 'g');
    if q is not distinct from r.qual and w is not distinct from r.with_check then
      continue;
    end if;
    if q is not null and w is not null then
      execute format('alter policy %I on public.%I using (%s) with check (%s)', r.policyname, r.tablename, q, w);
    elsif q is not null then
      execute format('alter policy %I on public.%I using (%s)', r.policyname, r.tablename, q);
    else
      execute format('alter policy %I on public.%I with check (%s)', r.policyname, r.tablename, w);
    end if;
    n := n + 1;
  end loop;
  raise notice '0108: % políticas con (select auth.uid())', n;
end $$;

-- ── 2. Índices duplicados ─────────────────────────────────────────────────────
-- Quedan: idx_profiles_institution_id, idx_submissions_student, idx_course_modules_course_area
drop index if exists public.profiles_institution_id_idx;
drop index if exists public.submissions_student_id_idx;
drop index if exists public.course_modules_area_idx;

-- ── 3. Índices para claves foráneas ───────────────────────────────────────────
create index if not exists certificates_course_id_idx              on public.certificates (course_id);
create index if not exists clone_attendance_teacher_id_idx         on public.clone_attendance (teacher_id);
create index if not exists clone_effectiveness_attendance_id_idx   on public.clone_effectiveness (attendance_id);
create index if not exists clone_effectiveness_teacher_id_idx      on public.clone_effectiveness (teacher_id);
create index if not exists clone_groups_course_id_idx              on public.clone_groups (course_id);
create index if not exists clone_groups_created_by_idx             on public.clone_groups (created_by);
create index if not exists clone_unit_plans_updated_by_idx         on public.clone_unit_plans (updated_by);
create index if not exists closing_records_course_id_idx           on public.closing_records (course_id);
create index if not exists closing_records_institution_id_idx      on public.closing_records (institution_id);
create index if not exists closing_records_instructor_id_idx       on public.closing_records (instructor_id);
create index if not exists cohorts_course_id_idx                   on public.cohorts (course_id);
create index if not exists course_enrollments_course_id_idx        on public.course_enrollments (course_id);
create index if not exists course_enrollments_institution_id_idx   on public.course_enrollments (institution_id);
create index if not exists course_progress_course_id_idx           on public.course_progress (course_id);
create index if not exists course_roster_institution_id_idx        on public.course_roster (institution_id);
create index if not exists course_roster_uploaded_by_idx           on public.course_roster (uploaded_by);
create index if not exists courses_created_by_idx                  on public.courses (created_by);
create index if not exists courses_institution_id_idx              on public.courses (institution_id);
create index if not exists courses_owner_id_idx                    on public.courses (owner_id);
create index if not exists forum_replies_author_id_idx             on public.forum_replies (author_id);
create index if not exists forum_topics_author_id_idx              on public.forum_topics (author_id);
create index if not exists institution_courses_assigned_by_idx     on public.institution_courses (assigned_by);
create index if not exists institution_courses_course_id_idx       on public.institution_courses (course_id);
create index if not exists instructor_institutions_institution_id_idx on public.instructor_institutions (institution_id);
create index if not exists messages_submission_id_idx              on public.messages (submission_id);
create index if not exists messages_to_user_id_idx                 on public.messages (to_user_id);
create index if not exists planes_estudio_creado_por_idx           on public.planes_estudio (creado_por);
create index if not exists planes_estudio_plan_padre_id_idx        on public.planes_estudio (plan_padre_id);
create index if not exists prepost_sessions_course_id_idx          on public.prepost_sessions (course_id);
create index if not exists prepost_supervisors_tutor_id_idx        on public.prepost_supervisors (tutor_id);
create index if not exists presence_unlocks_module_id_idx          on public.presence_unlocks (module_id);
create index if not exists profiles_last_course_id_idx             on public.profiles (last_course_id);
create index if not exists quiz_attempt_answers_course_id_idx      on public.quiz_attempt_answers (course_id);
create index if not exists quiz_attempts_module_id_idx             on public.quiz_attempts (module_id);
create index if not exists route_configs_institution_id_idx        on public.route_configs (institution_id);
create index if not exists student_guardians_updated_by_idx        on public.student_guardians (updated_by);
create index if not exists user_courses_assigned_by_idx            on public.user_courses (assigned_by);
create index if not exists user_courses_course_id_idx              on public.user_courses (course_id);
create index if not exists workshop_access_granted_by_idx          on public.workshop_access (granted_by);

-- Verificación: debe dar 0 políticas sin envolver y 0 claves foráneas sin índice.
select
  (select count(*) from pg_policies
    where schemaname = 'public'
      and regexp_replace(coalesce(qual, '') || ' ' || coalesce(with_check, ''),
                         '\( SELECT auth\.uid\(\) AS uid\)', '', 'g') ~ 'auth\.uid\(\)') as politicas_sin_envolver,
  (select count(*) from pg_constraint c
    where c.contype = 'f' and c.connamespace = 'public'::regnamespace
      and not exists (select 1 from pg_index i where i.indrelid = c.conrelid
                         and (i.indkey::int2[])[0:array_length(c.conkey, 1) - 1] @> c.conkey)) as fk_sin_indice;
