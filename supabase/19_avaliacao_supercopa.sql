-- Avaliação da Supercopa 2026 (representantes e atletas) · formulário supercopaafc.com.br/avaliacao.html
create table if not exists avaliacao_supercopa (
  id               bigserial primary key,
  criado_em        timestamptz not null default now(),
  perfil           text,            -- Representante / Atleta / Comissão técnica
  equipe           text,
  acolhimento      smallint check (acolhimento between 1 and 5),
  video_check      smallint check (video_check between 1 and 5),
  bebidas_coroa    smallint check (bebidas_coroa between 1 and 5),     -- null = não consumiu
  pizzaria_express smallint check (pizzaria_express between 1 and 5),  -- null = não consumiu
  nota_geral       smallint check (nota_geral between 0 and 10),
  melhor_estrutura text,            -- Sim / Uma das melhores / Não
  positivos        text,
  negativos        text
);
alter table avaliacao_supercopa enable row level security;   -- acesso só pela Edge Function

select 'ok' as tabela_criada, count(*) as respostas from avaliacao_supercopa;
