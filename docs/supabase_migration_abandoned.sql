-- Aetherna Nexus — permitir registrar partidas abandonadas
-- Rode no SQL Editor do Supabase ANTES de subir a versão do jogo que
-- grava result = 'abandoned' (sair/reiniciar/fechar a aba no meio).
-- Sem isto, o insert é recusado pela constraint e fica na fila local.
-- Projeto: erlhymsxhfmkndstijcq

do $$
declare
  cname text;
begin
  select conname into cname
  from pg_constraint
  where conrelid = 'public.matches'::regclass
    and contype = 'c'
    and pg_get_constraintdef(oid) ilike '%result%victory%';
  if cname is not null then
    execute format('alter table public.matches drop constraint %I', cname);
  end if;
end $$;

alter table public.matches
  add constraint matches_result_check
  check (result in ('victory', 'defeat', 'abandoned'));
