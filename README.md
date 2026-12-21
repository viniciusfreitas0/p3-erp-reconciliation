# ERP vs Fleet System Reconciliation

> **Portfolio case | Power BI · DAX · Power Query/M**  
> An honest description of a reconciliation-reporting case. The brief defines the subject and functionality; it does not establish production deployment, measured impact, scale, or that every feature is live.

## English

### Context

This case concerns a Power BI reconciliation of stock and consumption between an SAP ERP source and a fleet/work-order system. It is framed around comparing issue quantities and values across the two operational views. No real organization, source-system instance, supplier, employee, or transaction is identified here.

### Problem

The reporting need is to make stock/consumption differences and related purchasing context inspectable across systems. The required view includes issue quantities and values, with detail by category and position: requisition, purchase order, coverage, purchases, unit price, and purchase need. The categories are battery, oil filter, oil, brake pads, tire, and other. The brief does not specify a particular operational failure, baseline, or measured business outcome.

### Solution

The case describes a Power BI reconciliation report covering the listed categories and detail fields. Its stated functionality also includes average price by supplier and region, using synthetic labels only; record link/unlink tracking with pair counts, current status, and SLA in days derived using timestamps; and report-usage tracking. These are described as case functionality, not as independently verified live production features.

### Data flow and architecture

At a high level, the reporting flow is: SAP ERP and fleet/work-order data → Power Query/M preparation and shaping → a Power BI model with DAX calculations → reconciliation and purchasing views, record-link status/SLA information, and report-usage tracking. This is a conceptual flow based on the stated stack and functionality, not a verified deployment diagram or a claim about a specific connector, refresh schedule, hosting environment, or system integration method.

- **Sources:** SAP ERP and a fleet/work-order system (system roles only; no URLs or instance details).
- **Preparation:** Power Query/M.
- **Model and calculations:** Power BI and DAX.
- **Reporting:** issue quantities and values; category/position purchasing detail; synthetic supplier/region average-price views; link/unlink pair counts, status and SLA in days; usage tracking.

### Technical decisions

Power BI, DAX, and Power Query/M are the stated stack. The report’s analytical grain includes category and position, while the comparison covers stock and consumption across the two named system types. Link/unlink tracking is represented with pair counts, current status, and an SLA duration in days using timestamps. Average-price analysis is grouped by supplier and region, with synthetic labels. Values are entirely synthetic and displayed without currency. No specific DAX measure, data model schema, refresh behavior, matching rule, or production implementation detail is asserted here.

### Evidence and outcome

The deliverable described by this case is a Power BI reconciliation-reporting concept covering the functionality above. This README does not provide or claim validation evidence, adoption, operational results, savings, or performance metrics. **[IMPACT TO FILL WITH VERIFIED EVIDENCE]**

### Privacy, synthetic data, and limitations

All example data are **100% synthetic**. No real company names, data, supplier names, employee names, currency values, credentials, paths, or system URLs are used or disclosed. Supplier and region references in any example are synthetic labels. The brief does not establish deployment status, data volume, date range, refresh cadence, match accuracy, report usage results, SLA performance, or business impact; these remain unverified and are intentionally not claimed.

### Reproducibility outline

The local package includes a synthetic dataset, model diagram, DAX and Power Query/M examples, and an interactive portfolio demo. These materials illustrate how sample data could be shaped and inspected in reconciliation and tracking views; they are not a production PBIP project or evidence of a live system.

- [P3 interactive demo](https://viniciusfreitas0.github.io/cases/p3-erp-reconciliation/#demo)
- [Model diagram](model/model.png) · [Mermaid source](model/model.mmd)
- [DAX measures](dax/measures.dax) · [Power Query/M example](power-query/normalize_categories.m)
- [Synthetic reconciliation sample](samples/reconciliation_synthetic.csv)

---

## Português (Brasil)

### Contexto

Este caso aborda uma reconciliação, em Power BI, de estoque e consumo entre uma origem SAP ERP e um sistema de frota/ordens de serviço. O foco é comparar quantidades e valores de itens emitidos nas duas visões operacionais. Nenhuma organização, instância de sistema, pessoa fornecedora, funcionária ou transação real é identificada aqui.

### Problema

A necessidade de relatório é permitir a análise de diferenças de estoque/consumo e do contexto de compras relacionado entre sistemas. A visão requerida inclui quantidades e valores emitidos, com detalhamento por categoria e posição: requisição, pedido de compra, cobertura, compras, preço unitário e necessidade de compra. As categorias são bateria, filtro de óleo, óleo, pastilhas de freio, pneu e outros. O briefing não especifica uma falha operacional concreta, uma linha de base ou um resultado de negócio medido.

### Solução

O caso descreve um relatório de reconciliação em Power BI que contempla as categorias e os campos de detalhe listados. A funcionalidade descrita também inclui preço médio por fornecedor e região, usando somente rótulos sintéticos; rastreamento de vínculo/desvínculo de registros com contagem de pares, status atual e SLA em dias calculado com timestamps; e acompanhamento do uso do relatório. Esses itens são descritos como funcionalidades do caso, não como recursos em produção verificados de forma independente.

### Fluxo de dados e arquitetura

Em alto nível, o fluxo de relatório é: dados do SAP ERP e do sistema de frota/ordens de serviço → preparação e transformação no Power Query/M → modelo do Power BI com cálculos em DAX → visões de reconciliação e compras, informações de vínculo/status/SLA e acompanhamento de uso do relatório. Este é um fluxo conceitual baseado na stack e nas funcionalidades informadas, não um diagrama de implantação verificado nem uma afirmação sobre conectores, agenda de atualização, ambiente de hospedagem ou método de integração específicos.

- **Origens:** SAP ERP e um sistema de frota/ordens de serviço (somente os papéis dos sistemas; sem URLs ou detalhes de instância).
- **Preparação:** Power Query/M.
- **Modelo e cálculos:** Power BI e DAX.
- **Relatórios:** quantidades e valores emitidos; detalhe de compras por categoria/posição; visões de preço médio por fornecedor/região com rótulos sintéticos; contagens de pares vinculados/desvinculados, status e SLA em dias; acompanhamento de uso.

### Decisões técnicas

Power BI, DAX e Power Query/M são a stack informada. A granularidade analítica do relatório inclui categoria e posição, e a comparação abrange estoque e consumo entre os dois tipos de sistema mencionados. O rastreamento de vínculo/desvínculo é representado por contagens de pares, status atual e duração do SLA em dias, usando timestamps. A análise de preço médio é agrupada por fornecedor e região, com rótulos sintéticos. Os valores são totalmente sintéticos e apresentados sem moeda. Não se afirma nenhuma medida DAX específica, esquema de modelo, comportamento de atualização, regra de correspondência ou detalhe de implementação em produção.

### Evidências e resultado

A entrega descrita por este caso é um conceito de relatório de reconciliação em Power BI que contempla as funcionalidades acima. Este README não apresenta nem reivindica evidências de validação, adoção, resultados operacionais, economias ou métricas de desempenho. **[IMPACTO A PREENCHER COM EVIDÊNCIAS VERIFICADAS]**

### Privacidade, dados sintéticos e limitações

Todos os dados de exemplo são **100% sintéticos**. Nenhum nome real de empresa, dado real, nome de fornecedor, nome de funcionário, valor monetário, credencial, caminho ou URL de sistema é usado ou divulgado. Referências a fornecedores e regiões em exemplos são apenas rótulos sintéticos. O briefing não comprova status de implantação, volume de dados, período, frequência de atualização, precisão de correspondência, resultados de uso do relatório, desempenho de SLA ou impacto no negócio; esses pontos não foram verificados e não são apresentados como fatos.

### Roteiro de reprodutibilidade

O pacote local inclui conjunto de dados sintéticos, diagrama do modelo, exemplos DAX e Power Query/M e uma demo interativa de portfólio. Esses materiais ilustram como preparar os dados e inspecionar visões de reconciliação e acompanhamento; não são um projeto PBIP de produção nem evidência de sistema ativo.

- [Demo interativa P3](https://viniciusfreitas0.github.io/cases/p3-erp-reconciliation/#demo)
- [Diagrama do modelo](model/model.png) · [Fonte Mermaid](model/model.mmd)
- [Medidas DAX](dax/measures.dax) · [Exemplo Power Query/M](power-query/normalize_categories.m)
- [Amostra sintética de reconciliação](samples/reconciliation_synthetic.csv)

---

**Portfolio / Portfólio:** [https://viniciusfreitas0.github.io/](https://viniciusfreitas0.github.io/) · **LinkedIn:** [https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/](https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/)
