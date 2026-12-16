-- Asigna a Andrea Albornoz (andrea.albornoz2@ceinfes.com, ya es tutora) los dos
-- cursos de GenIA Impulsa (Comerciales y Consultores, migración 0101), para que
-- los vea en "📋 Capacitación CEINFES" y pueda crear grupos y proyectar los QR.
--
-- Requiere 0101. Correr completo en el SQL Editor de Supabase.

insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) = 'andrea.albornoz2@ceinfes.com'
   and c.name like 'Capacitación GenIA Impulsa%'
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: rol y cursos de Capacitación CEINFES activos
select p.email, p.role, c.name as curso, uc.is_active
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where lower(p.email) = 'andrea.albornoz2@ceinfes.com'
   and c.product_id = 'capacitacion-ceinfes'
 order by c.name;
