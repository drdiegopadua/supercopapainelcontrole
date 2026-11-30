-- ============================================================
-- Supercopa 2026 encerrada · backup + fechamento das edições
-- Rode no SQL Editor do Supabase (pode rodar mais de uma vez).
-- ============================================================

-- 1) BACKUP DENTRO DO BANCO: cópia congelada de cada tabela no esquema "backup_2026"
--    (a cópia fica guardada mesmo que alguém altere ou apague os dados originais)
create schema if not exists backup_2026;
do $$
declare t text;
begin
  foreach t in array array[
    'jogos','partidas','partida_eventos','atletas','torneio_equipes',
    'votos_destaque','galera_votos','destaques','premiacao',
    'avaliacao_supercopa','feedback','quiz_respostas',
    'inscricoes','equipes_pin','confirmacoes','consentimentos','assinaturas',
    'chat_mensagens','patrocinio_diario','noticias','config'
  ] loop
    if to_regclass('public.' || t) is not null then
      execute format('drop table if exists backup_2026.%I', t);
      execute format('create table backup_2026.%I as table public.%I', t, t);
    end if;
  end loop;
end $$;
-- ninguém de fora lê o esquema de backup (a função "api" não usa ele)
revoke all on schema backup_2026 from anon, authenticated;

-- 2) DESATIVA OS PINs DAS EQUIPES (cópia acima, em backup_2026.equipes_pin)
--    Sem PIN, ninguém mais cadastra/remove atletas, confirma presença ou assina pelo app.
delete from equipes_pin;

-- 3) Conferência: quantas linhas ficaram em cada cópia
select table_name as tabela,
       (xpath('/row/n/text()', query_to_xml(format('select count(*) as n from backup_2026.%I', table_name), false, true, '')))[1]::text::int as linhas
  from information_schema.tables
 where table_schema = 'backup_2026'
 order by 1;
