-- Asigna TODOS los cursos de Capacitación CEINFES (Uppie HSE, MAPA y TRAZA 360°)
-- a los tres tutores: Andrea Buitrago, Claudia Gacharná y Julián Bedoya.
-- Los tres ya tienen rol instructor. Idempotente: se puede volver a correr
-- cuando se agregue un curso nuevo al producto.
-- Correr completo en el SQL Editor de Supabase.
insert into public.user_courses (user_id, course_id, is_active)
select p.id, c.id, true
  from public.profiles p
  cross join public.courses c
 where lower(p.email) in ('andrea.buitrago2@ceinfes.com',
                          'claudia.gacharna2@ceinfes.com',
                          'julian.bedoya@ceinfes.com')
   and c.product_id = 'capacitacion-ceinfes'
   and c.assessment_mode = 'prepost'
   and c.parent_course_id is null
on conflict (user_id, course_id) do update set is_active = true;

-- Verificación: cada tutor debe tener los 5 cursos
select p.email, p.role, count(*) filter (where uc.is_active) as cursos,
       string_agg(c.name, ' · ' order by c.name) as nombres
  from public.user_courses uc
  join public.profiles p on p.id = uc.user_id
  join public.courses c on c.id = uc.course_id
 where c.product_id = 'capacitacion-ceinfes'
 group by p.email, p.role order by p.email;
