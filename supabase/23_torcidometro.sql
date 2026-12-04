-- Torcidômetro: a galera toca em "torcer" no app e o telão mostra qual torcida está mais forte
create table if not exists torcida (
  jogo          text not null,
  equipe        text not null,
  n             bigint not null default 0,
  atualizado_em timestamptz not null default now(),
  primary key (jogo, equipe)
);
alter table torcida enable row level security;   -- acesso só pela Edge Function

-- soma atômica (vários celulares tocando ao mesmo tempo não se perdem)
create or replace function torcer(p_jogo text, p_equipe text, p_n int)
returns bigint language sql as $$
  insert into torcida (jogo, equipe, n) values (p_jogo, p_equipe, greatest(0, least(p_n, 40)))
  on conflict (jogo, equipe) do update set n = torcida.n + excluded.n, atualizado_em = now()
  returning n;
$$;

select 'ok' as torcidometro_pronto;
