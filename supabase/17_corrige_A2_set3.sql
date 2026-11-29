-- A2 · ES VÔLEI × União vôlei — corrige o 3º set para 12 × 15 (vitória do União, 2 sets a 1)
-- Parciais: 24-26, 25-15, 12-15

update jogos
   set parciais       = '[{"a":24,"b":26},{"a":25,"b":15},{"a":12,"b":15}]'::jsonb,
       sets_casa      = 1,
       sets_visitante = 2,
       wo             = null,
       status         = 'finalizado',
       versao         = coalesce(versao, 0) + 1,
       atualizado_em  = now()
 where modalidade = 'volei' and id = 'A2';

-- placar manual / súmula: encerra a partida com o mesmo resultado (senão o telão continua "ao vivo")
update partidas
   set estado = estado
              || jsonb_build_object(
                   'historicoSets', '[{"a":24,"b":26},{"a":25,"b":15},{"a":12,"b":15}]'::jsonb,
                   'setsCasa', 1, 'setsVisitante', 2,
                   'pontosCasa', 12, 'pontosVisitante', 15,
                   'status', 'finalizada'),
       status        = 'finalizada',
       versao        = versao + 1,
       atualizado_em = now()
 where id = 'A2';

select id, casa, visitante, sets_casa, sets_visitante, parciais, status from jogos where modalidade = 'volei' and id = 'A2';
