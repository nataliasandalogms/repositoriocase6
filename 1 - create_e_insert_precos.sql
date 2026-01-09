-- Dados iniciais

-- Criar tabela Precos se não existir
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Precos' AND xtype='U')
BEGIN
    CREATE TABLE Precos (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Produto INT NOT NULL,
        Data_Referencia DATE NOT NULL,
        Preco DECIMAL(10,2) NOT NULL,
        CONSTRAINT UC_Produto_Data UNIQUE (Produto, Data_Referencia)
    );
    
    CREATE INDEX IX_Precos_Produto_Data ON Precos(Produto, Data_Referencia DESC);
END
GO

-- Produto 1: Preços nos últimos 30 dias
INSERT INTO Precos (Produto, Data_Referencia, Preco) VALUES
(1, DATEADD(DAY, -35, GETDATE()), 100.00),  -- Fora do limite (35 dias)
(1, DATEADD(DAY, -25, GETDATE()), 105.00),  -- Dentro do limite 30 dias
(1, DATEADD(DAY, -10, GETDATE()), 110.00),  -- Dentro do limite 30 dias
(1, DATEADD(DAY, -5, GETDATE()), 115.00),   -- Dentro do limite 5 dias
(1, DATEADD(DAY, -2, GETDATE()), 120.00),   -- Dentro do limite 1 dia
(1, DATEADD(DAY, -1, GETDATE()), 125.00),   -- Dentro do limite 1 dia
(1, GETDATE(), 130.00);                     -- Data atual

-- Produto 2: Preços apenas antigos (fora do limite de 30 dias)
INSERT INTO Precos (Produto, Data_Referencia, Preco) VALUES
(2, DATEADD(DAY, -40, GETDATE()), 200.00),
(2, DATEADD(DAY, -50, GETDATE()), 210.00);

-- Produto 3: Preços variados 
INSERT INTO Precos (Produto, Data_Referencia, Preco) VALUES
(3, DATEADD(DAY, -3, GETDATE()), 300.00),   -- Dentro do limite 5 dias
(3, DATEADD(DAY, -6, GETDATE()), 310.00),   -- Fora do limite 5 dias, dentro de 30
(3, DATEADD(DAY, -20, GETDATE()), 320.00);  -- Dentro do limite 30 dias

-- Produto 4: Preço exatamente no limite de 30 dias
INSERT INTO Precos (Produto, Data_Referencia, Preco) VALUES
(4, DATEADD(DAY, -30, GETDATE()), 400.00);

-- Produto 5: Preço exatamente no limite de 5 dias
INSERT INTO Precos (Produto, Data_Referencia, Preco) VALUES
(5, DATEADD(DAY, -5, GETDATE()), 500.00);

-- Produto 6: Preço exatamente no limite de 1 dia
INSERT INTO Precos (Produto, Data_Referencia, Preco) VALUES
(6, DATEADD(DAY, -1, GETDATE()), 600.00);

-- Visualizar dados inseridos
SELECT 
    Produto,
    Data_Referencia,
    Preco,
    DATEDIFF(DAY, Data_Referencia, GETDATE()) AS Dias_Atras
FROM Precos
ORDER BY Produto, Data_Referencia DESC;
GO
