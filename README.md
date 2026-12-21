# ERP Financial vs WMS Stock Reconciliation

> **Portfolio case | Power BI · DAX · Power Query/M | Electronics retail and distribution centers**  
> An honest description of a reconciliation-reporting case. The brief defines the subject and functionality; it does not establish production deployment, measured impact, scale, or that every feature is live.

## English

### Context

This case concerns a Power BI reconciliation of balances and average prices between an ERP financial source and a WMS stock system in a fictional electronics retail and distribution-center operation. It is framed around comparing stock balances across the two operational views. No real organization, source-system instance, supplier, employee, or transaction is identified here.

### Problem

The reporting need is to make balance and average-price differences and related purchasing context inspectable across systems. The required view includes balances and values, with detail by SKU category, supplier and regional: replenishment request, purchase order, coverage, purchases, average price, and purchase need. The categories are audio, power, network, peripherals, displays, and sensors. The brief does not specify a particular operational failure, baseline, or measured business outcome.

### Solution

The case describes a Power BI reconciliation report covering the listed categories and detail fields. Its stated functionality also includes average price by supplier and regional, using synthetic labels only; blocked/released inventory audit tracking with item counts, current status, and SLA in days derived using timestamps; and report-usage tracking. These are described as case functionality, not as independently verified live production features.

### Data flow and architecture

At a high level, the reporting flow is: ERP financial and WMS stock data → Power Query/M preparation and shaping → a Power BI model with DAX calculations → reconciliation and purchasing views, blocked/released audit status/SLA information, and report-usage tracking. This is a conceptual flow based on the stated stack and functionality, not a verified deployment diagram or a claim about a specific connector, refresh schedule, hosting environment, or system integration method.

- **Sources:** an ERP financial system and a WMS stock system (system roles only; no URLs or instance details).
- **Preparation:** Power Query/M.
- **Model and calculations:** Power BI and DAX.
- **Reporting:** balances and values; category/supplier/regional purchasing detail; synthetic supplier/regional average-price views; blocked/released item counts, status and SLA in days; usage tracking.

### Technical decisions

Power BI, DAX, and Power Query/M are the stated stack. The report’s analytical grain includes SKU category, supplier and regional, while the comparison covers balances across the two named system types. Blocked/released audit tracking is represented with item counts, current status, and an SLA duration in days using timestamps. Average-price analysis is grouped by supplier and regional, with synthetic labels. Values are entirely synthetic and displayed without currency. No specific DAX measure, data model schema, refresh behavior, matching rule, or production implementation detail is asserted here.

### Evidence and outcome

The deliverable described by this case is a Power BI reconciliation-reporting concept covering the functionality above. This README does not provide or claim validation evidence, adoption, operational results, savings, or performance metrics. **[IMPACT TO FILL WITH VERIFIED EVIDENCE]**

### Privacy, synthetic data, and limitations

All example data are **100% synthetic**. No real company names, data, supplier names, employee names, currency values, credentials, paths, or system URLs are used or disclosed. Supplier and regional references in any example are synthetic labels. The brief does not establish deployment status, data volume, date range, refresh cadence, match accuracy, report usage results, SLA performance, or business impact; these remain unverified and are intentionally not claimed.

### Reproducibility outline

The local package includes a synthetic dataset, model diagram, DAX and Power Query/M examples, and an interactive portfolio demo. These materials illustrate how sample data could be shaped and inspected in reconciliation and tracking views; they are not a production PBIP project or evidence of a live system.

- [P3 interactive demo](https://viniciusfreitas0.github.io/cases/p3-erp-reconciliation/#demo)
- [Model diagram](model/model.png) · [Mermaid source](model/model.mmd)
- [DAX measures](dax/measures.dax) · [Power Query/M example](power-query/normalize_categories.m)
- [Synthetic reconciliation sample](samples/reconciliation_synthetic.csv)

## Português (Brasil)

### Contexto

Este case trata de uma conciliação em Power BI de saldos e preços médios entre uma origem ERP financeira e um sistema WMS de estoque, em uma operação fictícia de varejo de eletrônicos e centros de distribuição. O foco é comparar saldos de estoque entre as duas visões operacionais. Nenhuma organização, instância de sistema de origem, fornecedor, pessoa ou transação real é identificada aqui.

### Problema

A necessidade de relatório é permitir a análise de divergências de saldo/preço médio e do contexto de compras relacionado entre sistemas. A visão requerida inclui saldos e valores, com detalhamento por categoria de SKU, fornecedor e regional: solicitação de reposição, pedido de compra, cobertura, compras, preço médio e necessidade de compra. As categorias são áudio, energia, rede, periféricos, telas e sensores. O briefing não especifica uma falha operacional concreta, uma linha de base ou um resultado de negócio medido.

### Solução

O case descreve um relatório de conciliação em Power BI que contempla as categorias e os campos de detalhe listados. A funcionalidade descrita também inclui preço médio por fornecedor e regional, usando somente rótulos sintéticos; auditoria de itens bloqueados/liberados no inventário com contagem de itens, status atual e SLA em dias calculado com timestamps; e acompanhamento do uso do relatório. Esses itens são descritos como funcionalidades do case, não como recursos em produção verificados de forma independente.

### Fluxo de dados e arquitetura

Em alto nível, o fluxo de relatório é: dados do ERP financeiro e do WMS de estoque → preparação e transformação no Power Query/M → modelo do Power BI com cálculos em DAX → visões de conciliação e compras, informações de auditoria de bloqueio/liberação, status e SLA e acompanhamento de uso do relatório. Este é um fluxo conceitual baseado na stack e nas funcionalidades informadas, não um diagrama de implantação verificado nem uma afirmação sobre conectores, agenda de atualização, ambiente de hospedagem ou método de integração específicos.

- **Origens:** um ERP financeiro e um sistema WMS de estoque (somente os papéis dos sistemas; sem URLs ou detalhes de instância).
- **Preparação:** Power Query/M.
- **Modelo e cálculos:** Power BI e DAX.
- **Relatórios:** saldos e valores; detalhe de compras por categoria/fornecedor/regional; visões de preço médio por fornecedor/regional com rótulos sintéticos; contagens de itens bloqueados/liberados, status e SLA em dias; acompanhamento de uso.

### Decisões técnicas

Power BI, DAX e Power Query/M são a stack informada. A granularidade analítica do relatório inclui categoria de SKU, fornecedor e regional, e a comparação abrange saldos entre os dois tipos de sistema mencionados. A auditoria de bloqueio/liberação é representada por contagens de itens, status atual e duração do SLA em dias, usando timestamps. A análise de preço médio é agrupada por fornecedor e regional, com rótulos sintéticos. Os valores são totalmente sintéticos e apresentados sem moeda. Não se afirma nenhuma medida DAX específica, esquema de modelo, comportamento de atualização, regra de correspondência ou detalhe de implementação em produção.

### Evidências e resultado

A entrega descrita por este case é um conceito de relatório de conciliação em Power BI que contempla as funcionalidades acima. Este README não apresenta nem reivindica evidências de validação, adoção, resultados operacionais, economias ou métricas de desempenho. **[IMPACTO A PREENCHER COM EVIDÊNCIAS VERIFICADAS]**

### Privacidade, dados sintéticos e limitações

Todos os dados de exemplo são **100% sintéticos**. Nenhum nome real de empresa, dado real, nome de fornecedor, nome de funcionário, valor monetário, credencial, caminho ou URL de sistema é usado ou divulgado. Referências a fornecedores e regionais em exemplos são apenas rótulos sintéticos. O briefing não comprova status de implantação, volume de dados, período, frequência de atualização, precisão de correspondência, resultados de uso do relatório, desempenho de SLA ou impacto no negócio; esses pontos não foram verificados e não são apresentados como fatos.

### Roteiro de reprodutibilidade

O pacote local inclui conjunto de dados sintéticos, diagrama do modelo, exemplos DAX e Power Query/M e uma demo interativa de portfólio. Esses materiais ilustram como preparar os dados e inspecionar visões de conciliação e acompanhamento; não são um projeto PBIP de produção nem evidência de sistema ativo.

- [Demo interativa P3](https://viniciusfreitas0.github.io/cases/p3-erp-reconciliation/#demo)
- [Diagrama do modelo](model/model.png) · [Fonte Mermaid](model/model.mmd)
- [Medidas DAX](dax/measures.dax) · [Exemplo Power Query/M](power-query/normalize_categories.m)
- [Amostra sintética de conciliação](samples/reconciliation_synthetic.csv)

---

**Portfolio / Portfólio:** [https://viniciusfreitas0.github.io/](https://viniciusfreitas0.github.io/) · [English version](https://viniciusfreitas0.github.io/?lang=en) · **LinkedIn:** [https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/](https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/)
