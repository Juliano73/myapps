# Nai Growth — iOS

App nativo em **SwiftUI** de **Crescimento Comercial** da NAI, baseado no app
**Nai Growth Android v2.3.0** (Expo / React Native). Centraliza os indicadores de
crescimento de negócios: dashboard de KPIs, funil de vendas (pipeline),
oportunidades, atividades e metas comerciais.

> Identidade e recursos extraídos do APK oficial (`com.naigrowth.mobile`):
> azul institucional **#005092** / **#023c69**, **Face ID** para desbloqueio,
> **comandos de voz** e backend em `https://social.myncc.com.br/api`.

## Funcionalidades

- **Trava por Face ID / Touch ID** — o app abre bloqueado e re-bloqueia ao ir
  para segundo plano (`LocalAuthentication`).
- **Dashboard** — atingimento da meta anual, KPIs (receita fechada, forecast
  ponderado, taxa de conversão, ticket médio), gráfico Receita × Meta
  (Swift Charts), resumo do funil e próximas atividades. Botão de **comando de
  voz** na barra de navegação.
- **Funil** — oportunidades por estágio (Prospecção → Qualificação → Proposta →
  Negociação → Fechamento), com total por estágio e avanço de etapa por swipe.
- **Oportunidades** — lista pesquisável com filtros por estágio, detalhe com
  forecast ponderado e **ações de contato** (Ligar, WhatsApp, Rota no Maps,
  LinkedIn) e cadastro de novas oportunidades.
- **Atividades** — agenda de tarefas (ligação, reunião, e-mail, visita,
  follow-up) ligadas às oportunidades, com marcação de concluído.
- **Metas** — acompanhamento de progresso de metas mensais e trimestrais.

## Paridade com o app Android

| Aspecto | Android (APK) | iOS (este projeto) |
|--------|----------------|--------------------|
| Nome / versão | Nai Growth 2.3.0 | Nai Growth 2.3.0 |
| Bundle/Package | `com.naigrowth.mobile` | `com.naigrowth.mobile` |
| Cor primária | `#005092` / `#023c69` | `BrandBlue` (#005092) |
| Desbloqueio | Face ID (expo-local-authentication) | Face ID (`LocalAuthentication`) |
| Voz | microfone (expo-av) | tela de comando de voz (UI) |
| Backend | `social.myncc.com.br/api` | `APIConfig.baseURL` |
| Ícone | logo fita + seta + barras | mesmo logo (extraído do APK) |

## Requisitos

- Xcode 16+
- iOS 17.0+
- Swift 5 / SwiftUI + Swift Charts + LocalAuthentication

## Como rodar

1. Abra `NaiGrowth/NaiGrowth.xcodeproj` no Xcode.
2. Selecione um simulador (ex.: iPhone 15) e pressione **⌘R**.

> Em simulador, use **Features ▸ Face ID ▸ Matching Face** para aprovar o
> desbloqueio biométrico.

O projeto usa **grupos sincronizados do Xcode 16**: arquivos adicionados à pasta
`NaiGrowth/NaiGrowth/` entram no target automaticamente.

## Estrutura

```
NaiGrowth/NaiGrowth/
├── NaiGrowthApp.swift        # entrada @main + trava biométrica
├── Auth/                     # AppLock + LockView (Face ID)
├── Models/Models.swift       # Lead, PipelineStage, Activity, Goal, formatação
├── Data/                     # GrowthStore (dados + métricas) + APIConfig
├── Theme/Theme.swift         # paleta azul NAI + estilo de cartão
├── Views/                    # Dashboard, Funil, Oportunidades, Atividades, Metas, Voz
│   └── Components/           # KPICard, StageTag, ContactActions, etc.
└── Assets.xcassets/          # AppIcon (logo real), AccentColor, BrandBlue
```

## Observações

- Os dados são de exemplo em memória (`GrowthStore`). A integração real é feita
  trocando `loadSampleData()` por chamadas a `APIConfig.baseURL`.
- A captura de áudio do comando de voz é um stub de UI; conectar à
  `Speech`/`AVFoundation` é o próximo passo.
- O código JS do app Android é bytecode Hermes, então as telas iOS foram
  reconstruídas em SwiftUI a partir da identidade visual, configuração (Expo),
  permissões e recursos extraídos do APK — não é um port 1:1 do código RN.
