-- Domingo 29/11 · mata-mata inteiro na Quadra principal - Eurico Vieira
-- Quartas conforme o sorteio (Jogo 1..4 = Q1..Q4) e horários da tabela (1h15 cada, a partir das 8h)
update jogos as j set casa = v.casa, visitante = v.visitante, origem_casa = v.oc, origem_visitante = v.ov,
       data = '2026-11-29', hora = v.hora::time, ordem = v.ordem, quadra = 'Quadra principal - Eurico Vieira', atualizado_em = now()
from (values
  ('Q3', 'Equipe UVI',  'RPB Volei',        '1B', '2D', '08:00', 13),
  ('Q2', 'União vôlei', 'CT das Montanhas', '1A', '2C', '09:15', 14),
  ('Q1', 'Super Vôlei', 'ES VÔLEI',         '1D', '2A', '10:30', 15),
  ('Q4', 'Supra Vôlei', 'CTVA Voleibol',    '1C', '2B', '11:45', 16)
) as v(id, casa, visitante, oc, ov, hora, ordem)
where j.modalidade = 'volei' and j.id = v.id;

-- semifinais e final: mesma quadra e mesmo dia (as equipes entram sozinhas com os vencedores)
update jogos set data = '2026-11-29', quadra = 'Quadra principal - Eurico Vieira', atualizado_em = now()
 where modalidade = 'volei' and id in ('SF1', 'SF2', 'FINAL');

select id, casa, visitante, data, hora, quadra, origem_casa, origem_visitante
  from jogos where modalidade = 'volei' and fase <> 'grupos' order by hora nulls last, id;
