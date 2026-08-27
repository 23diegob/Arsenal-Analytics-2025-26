/*
=========================================================
 ARSENAL ANALYTICS 2025/26
 ETAPA 01 - IMPORTAÇÃO DOS DADOS
=========================================================

Arquivo utilizado:
Arsenal_2025_26.csv

Fluxo:
CSV -> Jogos_Importacao -> Jogos

O CSV foi importado para a tabela Jogos_Importacao
utilizando o assistente "Importar Arquivo Simples"
do SQL Server Management Studio.
*/

USE Arsenal_Analytics;
GO


/* =====================================================
   1. CRIAÇÃO DA TABELA PRINCIPAL
   ===================================================== */

CREATE TABLE Jogos (
    ID INT PRIMARY KEY,
    DATA DATE,
    COMPETICAO VARCHAR(100),
    MANDANTE VARCHAR(100),
    VISITANTE VARCHAR(100),
    GOLS_MANDANTE INT,
    GOLS_VISITANTE INT
);
GO


/* =====================================================
   2. TRANSFERÊNCIA DOS DADOS IMPORTADOS
   ===================================================== */

INSERT INTO Jogos (
    ID,
    DATA,
    COMPETICAO,
    MANDANTE,
    VISITANTE,
    GOLS_MANDANTE,
    GOLS_VISITANTE
)

SELECT
    ROW_NUMBER() OVER (ORDER BY DATA) AS ID,
    DATA,
    COMPETICAO,
    MANDANTE,
    VISITANTE,
    GOLS_MANDANTE,
    GOLS_VISITANTE

FROM Jogos_Importacao;
GO


/* =====================================================
   3. VALIDAÇÃO DA IMPORTAÇÃO
   ===================================================== */

SELECT COUNT(*) AS Total_Jogos
FROM Jogos;