# Arsenal Analytics | Temporada 2025/26 

!\[Dashboard Arsenal Analytics](images/dashboard\_final.png)

## Sobre o projeto

Este é o meu primeiro projeto pessoal de análise de dados.

Como ainda estou no início dos meus estudos na área de tecnologia e dados, quis criar um projeto em que eu pudesse praticar diferentes etapas de um processo de análise, desde a organização dos dados até a construção de um dashboard final.

Como gosto bastante de futebol, escolhi analisar a temporada 2025/26 do Arsenal.

A ideia foi transformar os dados das partidas em informações mais fáceis de visualizar, utilizando **SQL Server para armazenamento e tratamento dos dados** e **Power BI para análise e visualização**.

Mais do que simplesmente criar gráficos, meu objetivo com este projeto foi entender melhor como funciona um fluxo de dados completo e colocar em prática conhecimentos que venho aprendendo.

\---

## Objetivo

O objetivo do Arsenal Analytics é apresentar de forma visual o desempenho do Arsenal ao longo da temporada 2025/26.

O dashboard permite analisar informações como:

* quantidade total de partidas;
* vitórias, empates e derrotas;
* gols marcados e sofridos;
* saldo de gols;
* aproveitamento;
* média de gols por partida;
* desempenho por competição;
* desempenho em casa e fora;
* evolução dos gols ao longo da temporada;
* partidas decididas nos pênaltis.

Também foram considerados os diferentes torneios disputados pelo clube durante a temporada.

\---

## Tecnologias utilizadas

Durante o desenvolvimento do projeto utilizei:

* **SQL Server** — armazenamento e tratamento dos dados;
* **SQL Server Management Studio (SSMS)** — criação e execução das consultas SQL;
* **Power BI** — construção do dashboard e das visualizações;
* **DAX** — criação das medidas utilizadas no dashboard;
* **CSV** — base inicial utilizada para importar os dados;
* **GitHub** — documentação e organização do projeto.

\---

## Fluxo do projeto

O projeto foi desenvolvido seguindo este fluxo:

```text
Base CSV
   ↓
SQL Server
   ↓
Importação dos dados
   ↓
Tratamento com SQL
   ↓
Criação da View Analítica
   ↓
Conexão com Power BI
   ↓
Criação de medidas em DAX
   ↓
Dashboard interativo
```

Essa estrutura me ajudou a entender melhor a ideia de não utilizar os dados diretamente na visualização, realizando antes uma etapa de organização e tratamento.

\---

## Tratamento dos dados com SQL

Os dados das partidas foram importados para o SQL Server e posteriormente tratados para facilitar as análises.

Entre os campos criados durante o tratamento estão:

* `Local` — identifica se o Arsenal jogou em casa ou fora;
* `Gols\\\_Arsenal` — quantidade de gols marcados pelo Arsenal;
* `Gols\\\_Sofridos` — quantidade de gols sofridos;
* `Resultado` — vitória, empate ou derrota;
* `Resultado\\\_Final` — considera também partidas decididas nos pênaltis;
* `Pontos` — pontuação baseada na regra de 3 pontos por vitória, 1 por empate e 0 por derrota.

Também foi criada a view:

```sql
vw\\\_Jogos\\\_Arsenal
```

Ela concentra os dados já tratados e foi utilizada como principal fonte para o Power BI.

\---

## Tratamento de partidas decididas nos pênaltis

Durante a temporada existiram partidas eliminatórias que terminaram empatadas no tempo regulamentar e foram decididas nos pênaltis.

Para evitar que essas partidas fossem apresentadas simplesmente como empates, foram adicionadas informações específicas para identificar:

* placar da disputa de pênaltis;
* vencedor da disputa;
* vitória nos pênaltis;
* derrota nos pênaltis.

Dessa forma, o dashboard consegue diferenciar o resultado do tempo regulamentar do resultado final da partida.

\---

## Dashboard

O dashboard foi desenvolvido no Power BI com foco em uma visualização simples e direta.

### Principais indicadores

* **63 partidas**
* **44 vitórias**
* **10 empates**
* **7 derrotas**
* **121 gols marcados**
* **43 gols sofridos**
* **78 de saldo de gols**
* **76,2% de aproveitamento**

Além dos indicadores gerais, foram criados filtros para analisar os dados por:

* competição;
* partidas em casa;
* partidas fora de casa.

\---

## Competições analisadas

A base contém partidas das seguintes competições:

* Premier League
* UEFA Champions League
* FA Cup
* EFL Cup

Na temporada analisada, o Arsenal terminou como **campeão da Premier League** e **vice-campeão da UEFA Champions League**, conquistas que também foram representadas visualmente no dashboard.

\---

## Medidas em DAX

Além do tratamento realizado no SQL Server, algumas métricas foram criadas diretamente no Power BI utilizando DAX.

Exemplos:

```DAX
Total Jogos =
COUNTROWS(vw\\\_Jogos\\\_Arsenal)
```

```DAX
Gols Marcados =
SUM(vw\\\_Jogos\\\_Arsenal\\\[Gols\\\_Arsenal])
```

```DAX
Gols Sofridos =
SUM(vw\\\_Jogos\\\_Arsenal\\\[Gols\\\_Sofridos])
```

```DAX
Saldo de Gols =
\\\[Gols Marcados] - \\\[Gols Sofridos]
```

```DAX
Média de Gols por Jogo =
DIVIDE(\\\[Gols Marcados], \\\[Total Jogos], 0)
```

Essas medidas foram utilizadas nos cartões e gráficos do dashboard.

\---

## Estrutura do repositório

```text
Arsenal-Analytics-2025-26
│
├── data
│   └── Arsenal\\\_2025\\\_26.csv
│
├── images
│   └── dashboard\\\_final.png
│
├── powerbi
│   └── Arsenal\\\_Analytics\\\_2025-26\\\_Final.pbix
│
├── sql
│   ├── 01\\\_importacao.sql
│   ├── 02\\\_tratamento.sql
│   ├── 03\\\_penaltis.sql
│   └── 04\\\_validacao.sql
│
└── README.md
```

### Arquivos SQL

**01\_importacao.sql**  
Documenta a criação da tabela principal e a transferência dos dados importados.

**02\_tratamento.sql**  
Contém a criação da view analítica e os tratamentos utilizados para analisar o Arsenal.

**03\_penaltis.sql**  
Realiza o tratamento específico das partidas decididas nos pênaltis.

**04\_validacao.sql**  
Contém consultas utilizadas para conferir os dados antes da utilização no Power BI.

\---

## O que aprendi com o projeto

Por ser meu primeiro projeto pessoal, uma das partes mais importantes foi conseguir acompanhar praticamente todo o processo de construção de uma análise.

Durante o desenvolvimento pude praticar:

* importação de dados para o SQL Server;
* criação e manipulação de tabelas;
* consultas com `SELECT`, `CASE`, `GROUP BY`, `SUM` e `COUNT`;
* criação de views;
* tratamento de situações específicas nos dados;
* validação dos resultados com SQL;
* conexão entre SQL Server e Power BI;
* criação de medidas com DAX;
* criação de filtros e gráficos interativos;
* organização visual de um dashboard;
* documentação de um projeto para o GitHub.

Também percebi na prática que uma parte importante da análise de dados acontece antes da criação dos gráficos: é necessário conferir, organizar e entender os dados para que a visualização final faça sentido.

\---

## Considerações finais

Este projeto representa um dos meus primeiros passos estudando e colocando em prática conceitos relacionados a **dados, SQL e Business Intelligence**.

Ainda tenho muito para aprender e melhorar, mas desenvolver o Arsenal Analytics me permitiu sair um pouco da teoria e construir algo do início ao fim.

Pretendo continuar criando novos projetos e, com o tempo, aplicar técnicas e ferramentas cada vez mais avançadas.

\---

## Autor

**Diego de Oliveira Brandão**

Projeto pessoal desenvolvido para estudo e prática de **SQL Server, Power BI e análise de dados**.



