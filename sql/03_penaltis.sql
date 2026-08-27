/*
=========================================================
 ARSENAL ANALYTICS 2025/26
 ETAPA 03 - TRATAMENTO DE PÊNALTIS
=========================================================

Algumas partidas eliminatórias terminaram empatadas
no tempo regulamentar e foram decididas nos pênaltis.

Para representar corretamente esses jogos no dashboard,
foram adicionadas informações específicas sobre as
disputas de pênaltis e criado o campo Resultado_Final.
*/

USE Arsenal_Analytics;
GO


/* =====================================================
   1. ADIÇÃO DAS COLUNAS DE PÊNALTIS
   ===================================================== */

ALTER TABLE dbo.Jogos
ADD
    PENALTIS_MANDANTE INT NULL,
    PENALTIS_VISITANTE INT NULL,
    DECIDIDO_PENALTIS VARCHAR(10) NULL,
    VENCEDOR_PENALTIS VARCHAR(100) NULL;
GO


/* =====================================================
   2. JOGOS DECIDIDOS NOS PÊNALTIS
   ===================================================== */


/* Arsenal 1 x 1 Crystal Palace
   Arsenal venceu por 8 x 7 nos pênaltis */

UPDATE dbo.Jogos
SET
    PENALTIS_MANDANTE = 8,
    PENALTIS_VISITANTE = 7,
    DECIDIDO_PENALTIS = 'Sim',
    VENCEDOR_PENALTIS = 'Arsenal'
WHERE DATA = '2025-12-23'
  AND MANDANTE = 'Arsenal'
  AND VISITANTE = 'Crystal Palace';
GO


/* Paris Saint-Germain 1 x 1 Arsenal
   PSG venceu por 4 x 3 nos pênaltis */

UPDATE dbo.Jogos
SET
    PENALTIS_MANDANTE = 4,
    PENALTIS_VISITANTE = 3,
    DECIDIDO_PENALTIS = 'Sim',
    VENCEDOR_PENALTIS = 'Paris Saint-Germain'
WHERE DATA = '2026-05-30'
  AND MANDANTE = 'Paris Saint-Germain'
  AND VISITANTE = 'Arsenal';
GO


/* Demais partidas não foram decididas nos pênaltis */

UPDATE dbo.Jogos
SET DECIDIDO_PENALTIS = 'Não'
WHERE DECIDIDO_PENALTIS IS NULL;
GO


/* =====================================================
   3. ATUALIZAÇÃO DA VIEW ANALÍTICA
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

    PENALTIS_MANDANTE,
    PENALTIS_VISITANTE,
    DECIDIDO_PENALTIS,
    VENCEDOR_PENALTIS,


    /* LOCAL DA PARTIDA */

    CASE
        WHEN MANDANTE = 'Arsenal'
            THEN 'Casa'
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


    /* RESULTADO NO TEMPO REGULAMENTAR */

    CASE
        WHEN
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END)
            >
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END)
            THEN 'Vitória'

        WHEN
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END)
            <
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END)
            THEN 'Derrota'

        ELSE 'Empate'
    END AS Resultado,


    /* RESULTADO FINAL DA PARTIDA */

    CASE

        WHEN DECIDIDO_PENALTIS = 'Sim'
             AND VENCEDOR_PENALTIS = 'Arsenal'
            THEN 'Vitória nos Pênaltis'

        WHEN DECIDIDO_PENALTIS = 'Sim'
             AND VENCEDOR_PENALTIS <> 'Arsenal'
            THEN 'Derrota nos Pênaltis'

        WHEN
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END)
            >
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END)
            THEN 'Vitória'

        WHEN
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END)
            <
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END)
            THEN 'Derrota'

        ELSE 'Empate'

    END AS Resultado_Final,


    /* PONTOS - REGRA TRADICIONAL 3/1/0 */

    CASE
        WHEN
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_MANDANTE
                ELSE GOLS_VISITANTE
            END)
            >
            (CASE
                WHEN MANDANTE = 'Arsenal'
                    THEN GOLS_VISITANTE
                ELSE GOLS_MANDANTE
            END)
            THEN 3

        WHEN GOLS_MANDANTE = GOLS_VISITANTE
            THEN 1

        ELSE 0
    END AS Pontos


FROM dbo.Jogos;
GO