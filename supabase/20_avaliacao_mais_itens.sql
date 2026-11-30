-- Avaliação Supercopa 2026 · novos itens (1 a 5 estrelas; null = não usou / não assistiu)
alter table avaliacao_supercopa
  add column if not exists organizacao smallint check (organizacao between 1 and 5),
  add column if not exists comunicacao smallint check (comunicacao between 1 and 5),
  add column if not exists alojamento  smallint check (alojamento  between 1 and 5),
  add column if not exists arbitragem  smallint check (arbitragem  between 1 and 5),
  add column if not exists formato     smallint check (formato     between 1 and 5),
  add column if not exists app_site    smallint check (app_site    between 1 and 5),
  add column if not exists transmissao smallint check (transmissao between 1 and 5);

delete from avaliacao_supercopa where perfil = 'TESTE';   -- limpa os envios de teste

select column_name from information_schema.columns where table_name = 'avaliacao_supercopa' order by ordinal_position;
