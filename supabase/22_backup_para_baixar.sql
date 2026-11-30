-- ============================================================
-- Backup para BAIXAR (fica no seu computador, fora do Supabase)
-- Rode no SQL Editor e, no resultado, clique em "Export" → "Download CSV".
-- Cada linha é uma tabela inteira em formato JSON.
-- ============================================================
select 'jogos' as tabela, count(*) as linhas, coalesce(json_agg(t), '[]') as dados from jogos t
union all select 'partidas', count(*), coalesce(json_agg(t), '[]') from partidas t
union all select 'atletas', count(*), coalesce(json_agg(t), '[]') from atletas t
union all select 'torneio_equipes', count(*), coalesce(json_agg(t), '[]') from torneio_equipes t
union all select 'votos_destaque', count(*), coalesce(json_agg(t), '[]') from votos_destaque t
union all select 'galera_votos', count(*), coalesce(json_agg(t), '[]') from galera_votos t
union all select 'destaques', count(*), coalesce(json_agg(t), '[]') from destaques t
union all select 'avaliacao_supercopa', count(*), coalesce(json_agg(t), '[]') from avaliacao_supercopa t
union all select 'feedback', count(*), coalesce(json_agg(t), '[]') from feedback t
union all select 'quiz_respostas', count(*), coalesce(json_agg(t), '[]') from quiz_respostas t
union all select 'inscricoes', count(*), coalesce(json_agg(t), '[]') from inscricoes t
union all select 'consentimentos', count(*), coalesce(json_agg(t), '[]') from consentimentos t
union all select 'assinaturas', count(*), coalesce(json_agg(t), '[]') from assinaturas t
union all select 'patrocinio_diario', count(*), coalesce(json_agg(t), '[]') from patrocinio_diario t;
