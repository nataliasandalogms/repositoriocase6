-- com horário atual
EXEC sp_obter_ultimo_preco @produto_id = 1;

-- com diferentes horários
EXEC sp_obter_ultimo_preco @produto_id = 1, @data_consulta = '2026-01-09 09:00:00';  -- Antes das 10h (1 dia)
EXEC sp_obter_ultimo_preco @produto_id = 1, @data_consulta = '2026-01-09 12:00:00';  -- Antes das 13h (5 dias)
EXEC sp_obter_ultimo_preco @produto_id = 1, @data_consulta = '2026-01-09 15:00:00';  -- Após 13h (30 dias)

-- com produto sem preço recente
EXEC sp_obter_ultimo_preco @produto_id = 2, @data_consulta = '2026-01-09 09:00:00';

-- Teste com produto inexistente
EXEC sp_obter_ultimo_preco @produto_id = 99;

-- Testes de casos de borda
EXEC sp_obter_ultimo_preco @produto_id = 4, @data_consulta = '2026-01-09 15:00:00';  -- Limite 30 dias
EXEC sp_obter_ultimo_preco @produto_id = 5, @data_consulta = '2026-01-09 12:00:00';  -- Limite 5 dias
EXEC sp_obter_ultimo_preco @produto_id = 6, @data_consulta = '2026-01-09 09:00:00';  -- Limite 1 dia