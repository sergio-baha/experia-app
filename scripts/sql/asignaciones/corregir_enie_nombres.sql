-- Corrige los nombres que se crearon sin Ñ (scripts/sql/asignaciones/crear_estudiantes_andrea_albornoz.sql
-- los escribió en ASCII: "Castaneda", "Munoz"). Actualiza el perfil, los metadatos
-- de la cuenta y las clases en vivo ya dadas (informes y ranking).
-- Correr completo en el SQL Editor de Supabase.
do $$
declare r record;
begin
  for r in select * from (values
    ('edicson.castaneda@ceinfes.com', 'Edicson Castañeda'),
    ('maria.munoz@ceinfes.com',       'Maria Muñoz')
  ) as t(email, nombre) loop
    update public.profiles set name = r.nombre where lower(email) = r.email;
    update auth.users set raw_user_meta_data = coalesce(raw_user_meta_data, '{}'::jsonb) || jsonb_build_object('name', r.nombre)
      where lower(email) = r.email;
    update public.live_participants lp set nombre = r.nombre
      from public.profiles p where p.id = lp.user_id and lower(p.email) = r.email and lp.apellido is null;
    raise notice 'Corregido: %', r.nombre;
  end loop;
end $$;

-- Verificación
select email, name from public.profiles where email in ('edicson.castaneda@ceinfes.com', 'maria.munoz@ceinfes.com');
