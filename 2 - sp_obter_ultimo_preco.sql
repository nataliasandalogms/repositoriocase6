-- Retorna o último preço válido para um produto com base no horário atual

CREATE OR ALTER PROCEDURE sp_obter_ultimo_preco
    @produto_id INT,
    @data_consulta DATETIME = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Se data_consulta não for fornecida, usa a data/hora atual
    IF @data_consulta IS NULL
        SET @data_consulta = GETDATE();
    
    -- Determinar o número máximo de dias para busca baseado no horário
    DECLARE @dias_limite INT;
    DECLARE @hora_consulta INT = DATEPART(HOUR, @data_consulta);
    
    IF @hora_consulta < 10  -- Até as 10h
        SET @dias_limite = 1;
    ELSE IF @hora_consulta < 13  -- Até as 13h
        SET @dias_limite = 5;
    ELSE  -- Após as 13h
        SET @dias_limite = 30;
    
    -- Calcular data limite para busca
    DECLARE @data_limite DATE = DATEADD(DAY, -@dias_limite, CAST(@data_consulta AS DATE));
    
    -- Buscar o último preço válido dentro do período
    SELECT TOP 1
        @produto_id AS Produto,
        p.Data_Referencia,
        p.Preco,
        'OK' AS Status,
        'Preço encontrado com sucesso' AS Mensagem
    FROM Precos p
    WHERE p.Produto = @produto_id
        AND p.Data_Referencia >= @data_limite
        AND p.Data_Referencia <= CAST(@data_consulta AS DATE)
    ORDER BY p.Data_Referencia DESC;
    
    -- Se não encontrou nenhum preço, retornar zero e status erro
    IF @@ROWCOUNT = 0
    BEGIN
        SELECT 
            @produto_id AS Produto,
            NULL AS Data_Referencia,
            0.00 AS Preco,
            'ERRO' AS Status,
            'Preço não encontrado para o período de ' + CAST(@dias_limite AS VARCHAR) + ' dia(s)' AS Mensagem;
    END
END;
GO