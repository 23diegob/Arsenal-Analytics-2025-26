/*
=========================================================
 ARSENAL ANALYTICS 2025/26
 ETAPA 02 - TRATAMENTO DOS DADOS
=========================================================

Nesta etapa, os dados da tabela Jogos são transformados
em informações específicas do Arsenal para facilitar
as análises no Power BI.

São calculados:
- Local da partida
- Gols marcados pelo Arsenal
- Gols sofridos pelo Arsenal
- Resultado da partida
- Pontos obtidos
*/

USE Arsenal_Analytics;
GO


/* =====================================================
   CRIAÇÃO DA VIEW ANALÍTICA
   ===================================================== */

CREATE OR ALTER VIEW dbo.vw_Jogos_Arsenal AS

SELECT
    ID,
    DATA,
    COMPETICAO,
    MANDANTE,
    VISITANTE,
    GOLS_MANDANTE,
    GOLS_VISITANTE,


    /* LOCAL DA PARTIDA */

    CASE
        WHEN MANDANTE = 'Arsenal' THEN 'Casa'
        ELSE 'Fora'
    END AS Local,


    /* GOLS MARCADOS PELO ARSENAL */

    CASE
        WHEN MANDANTE = 'Arsenal'
            THEN GOLS_MANDANTE
        ELSE GOLS_VISITANTE
    END AS Gols_Arsenal,


    /* GOLS SOFRIDOS PELO ARSENAL */

    CASE
        WHEN MANDANTE = 'Arsenal'
            THEN GOLS_VISITANTE
        ELSE GOLS_MANDANTE
    END AS Gols_Sofridos,


    /* RESULTADO DA PARTIDA */

    CASE
        WHEN
            CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END
            >
            CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END
            THEN 'Vitória'

        WHEN
            CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END
            <
            CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END
            THEN 'Derrota'

        ELSE 'Empate'
    END AS Resultado,


    /* PONTOS OBTIDOS */

    CASE
        WHEN
            CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END
            >
            CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END
            THEN 3

        WHEN GOLS_MANDANTE = GOLS_VISITANTE
            THEN 1

        ELSE 0
    END AS Pontos


FROM dbo.Jogos;
GO