# Nai Growth — iOS

App nativo em **SwiftUI** de **Crescimento Comercial** da NAI. Centraliza os
indicadores de crescimento de negócios: dashboard de KPIs, funil de vendas
(pipeline), gestão de leads e acompanhamento de metas comerciais.

> Soluções da NAI cobertas como segmentos comerciais: **GRC**, **ESG**, **IoT**
> e **Consultoria**.

## Funcionalidades

- **Dashboard** — atingimento da meta anual, KPIs (receita fechada, forecast
  ponderado, taxa de conversão, ticket médio), gráfico Receita × Meta
  (Swift Charts) e resumo do funil.
- **Funil** — leads agrupados por estágio (Prospecção → Qualificação → Proposta
  → Negociação → Fechamento), com total por estágio e avanço de etapa por swipe.
- **Leads** — lista pesquisável com filtros por estágio, detalhe da oportunidade
  (forecast ponderado) e cadastro de novos leads.
- **Metas** — acompanhamento de progresso de metas mensais e trimestrais.

## Requisitos

- Xcode 16+
- iOS 17.0+
- Swift 5 / SwiftUI + Swift Charts

## Como rodar

1. Abra `NaiGrowth/NaiGrowth.xcodeproj` no Xcode.
2. Selecione um simulador (ex.: iPhone 15) e pressione **⌘R**.

O projeto usa **grupos sincronizados do Xcode 16**
(`PBXFileSystemSynchronizedRootGroup`): qualquer arquivo adicionado à pasta
`NaiGrowth/NaiGrowth/` é incluído automaticamente no target, sem editar o
`project.pbxproj`.

## Estrutura

```
NaiGrowth/
├── NaiGrowth.xcodeproj/
└── NaiGrowth/
    ├── NaiGrowthApp.swift        # entrada @main
    ├── Models/Models.swift       # Lead, PipelineStage, Goal, formatação
    ├── Data/GrowthStore.swift    # store observável + métricas + dados de exemplo
    ├── Theme/Theme.swift         # paleta NAI e estilo de cartão
    ├── Views/                    # Dashboard, Funil, Leads, Metas, detalhe, novo lead
    │   └── Components/           # KPICard, StageTag, GoalProgressBar, etc.
    └── Assets.xcassets/          # AccentColor / BrandGreen
```

## Dados

Os dados são de exemplo e ficam em memória em `GrowthStore`. O ponto de
extensão para integrar a um CRM/serviço NAI é substituir `loadSampleData()`
por uma camada de rede, mantendo a mesma interface publicada (`@Published`).
