-- Nuflow · Comprador nas vendas da Captação e da Sense
-- Rodar UMA vez no Supabase: SQL Editor > New query > colar tudo > Run.
-- Pode rodar de novo sem problema (não apaga nada).

-- Comprador e dados da venda de cada bike vendida:
-- { nome, cpf, rg, tel, email, cep, end, cidade, estado, valor_venda, sinal, comissao, pagamento, canal, obs }
alter table submissoes add column if not exists comprador jsonb;

-- Faz a API enxergar a coluna nova na hora
notify pgrst, 'reload schema';
