-- Asigna a Yeimy Katherine Bustos (yeimy.bustos2@ceinfes.com, la cuenta de tutora)
-- los cursos de Capacitación CEINFES de GenIA Impulsa (Comerciales y Consultores)
-- y de PENSAR (Simulacros EB y DB — Ejecutivos comerciales), los mismos de Andrea
-- Albornoz. Con 0102 además ve los grupos que cree Andrea.
--
-- Requiere 0100, 0101 y 0102. Correr completo en el SQL Editor de Supabase.

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) = 'yeimy.bustos2@ceinfes.com'
   and (c.name like 'Capacitación GenIA Impulsa%' or c.name like 'Capacitación Simulacros EB y DB%')
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: rol, cursos y a quién supervisa
select p.email, p.role, c.name as curso, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where lower(p.email) = 'yeimy.bustos2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes'
 order by c.name;
