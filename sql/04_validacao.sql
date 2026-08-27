/*
=========================================================
 ARSENAL ANALYTICS 2025/26
 ETAPA 04 - VALIDAÇÃO DOS DADOS
=========================================================

Consultas utilizadas para conferir se os dados tratados
estão consistentes antes da utilização no Power BI.
*/

USE Arsenal_Analytics;
GO


/* =====================================================
   1. RESUMO GERAL DA TEMPORADA
   ===================================================== */

SELECT
    COUNT(*) AS Total_Jogos,
    SUM(Gols_Arsenal) AS Gols_Marcados,
    SUM(Gols_Sofridos) AS Gols_Sofridos
FROM dbo.vw_Jogos_Arsenal;
GO


/* =====================================================
   2. DISTRIBUIÇÃO DOS RESULTADOS
   ===================================================== */

SELECT
    Resultado_Final,
    COUNT(*) AS Quantidade
FROM dbo.vw_Jogos_Arsenal
GROUP BY Resultado_Final
ORDER BY Quantidade DESC;
GO


/* =====================================================
   3. DESEMPENHO POR COMPETIÇÃO
   ===================================================== */

SELECT
    COMPETICAO,
    COUNT(*) AS Jogos,
    SUM(Gols_Arsenal) AS Gols_Marcados,
    SUM(Gols_Sofridos) AS Gols_Sofridos
FROM dbo.vw_Jogos_Arsenal
GROUP BY COMPETICAO
ORDER BY Jogos DESC;
GO


/* =====================================================
   4. DESEMPENHO COMO MANDANTE E VISITANTE
   ===================================================== */

SELECT
    Local,
    COUNT(*) AS Jogos,
    SUM(Gols_Arsenal) AS Gols_Marcados,
    SUM(Gols_Sofridos) AS Gols_Sofridos
FROM dbo.vw_Jogos_Arsenal
GROUP BY Local;
GO


/* =====================================================
   5. VALIDAÇÃO DA PREMIER LEAGUE
   ===================================================== */

SELECT
    COUNT(*) AS Jogos,
    SUM(Gols_Arsenal) AS Gols_Marcados,
    SUM(Gols_Sofridos) AS Gols_Sofridos,
    SUM(Pontos) AS Pontos
FROM dbo.vw_Jogos_Arsenal
WHERE COMPETICAO = 'Premier League';
GO


/* =====================================================
   6. PARTIDAS DECIDIDAS NOS PÊNALTIS
   ===================================================== */

SELECT
    DATA,
    COMPETICAO,
    MANDANTE,
    VISITANTE,
    GOLS_MANDANTE,
    GOLS_VISITANTE,
    PENALTIS_MANDANTE,
    PENALTIS_VISITANTE,
    VENCEDOR_PENALTIS,
    Resultado_Final
FROM dbo.vw_Jogos_Arsenal
WHERE DECIDIDO_PENALTIS = 'Sim';
GO