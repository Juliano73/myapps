//
//  Models.swift
//  Nai Growth
//
//  Modelos de domínio do app de crescimento comercial.
//

import Foundation
import SwiftUI

// MARK: - Estágio do funil de vendas

enum PipelineStage: String, CaseIterable, Identifiable, Codable {
    case prospeccao  = "Prospecção"
    case qualificacao = "Qualificação"
    case proposta    = "Proposta"
    case negociacao  = "Negociação"
    case fechamento  = "Fechamento"

    var id: String { rawValue }

    /// Ordem do estágio no funil (0 = topo).
    var order: Int { Self.allCases.firstIndex(of: self) ?? 0 }

    var systemImage: String {
        switch self {
        case .prospeccao:   return "scope"
        case .qualificacao: return "checklist"
        case .proposta:     return "doc.text"
        case .negociacao:   return "bubble.left.and.bubble.right"
        case .fechamento:   return "checkmark.seal"
        }
    }

    var color: Color {
        switch self {
        case .prospeccao:   return Theme.accentLight
        case .qualificacao: return Theme.brand
        case .proposta:     return Theme.brandDark
        case .negociacao:   return Theme.barAmber
        case .fechamento:   return .green
        }
    }
}

// MARK: - Origem do lead

enum LeadSource: String, CaseIterable, Identifiable, Codable {
    case indicacao  = "Indicação"
    case eventos    = "Eventos"
    case inbound    = "Inbound"
    case outbound   = "Outbound"
    case parceria   = "Parceria"

    var id: String { rawValue }
}

// MARK: - Segmento de mercado (alinhado às soluções NAI: GRC, ESG, IoT)

enum Segment: String, CaseIterable, Identifiable, Codable {
    case grc = "GRC"
    case esg = "ESG"
    case iot = "IoT"
    case consultoria = "Consultoria"

    var id: String { rawValue }
}

// MARK: - Lead / Oportunidade comercial

struct Lead: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var company: String
    var contact: String
    var segment: Segment
    var source: LeadSource
    var stage: PipelineStage
    var value: Double          // valor estimado do negócio (R$)
    var probability: Int       // 0–100 (%)
    var owner: String          // responsável comercial
    var createdAt: Date
    var nextActionAt: Date?
    var phone: String? = nil       // telefone/WhatsApp (formato E.164: +55...)
    var address: String? = nil     // endereço para rota (Maps/Waze)
    var linkedin: String? = nil    // URL do perfil/empresa no LinkedIn

    /// Valor ponderado pela probabilidade — usado para forecast.
    var weightedValue: Double { value * Double(probability) / 100.0 }
}

// MARK: - Atividade comercial (tarefas/agenda ligadas a oportunidades)

enum ActivityKind: String, CaseIterable, Identifiable, Codable {
    case ligacao   = "Ligação"
    case reuniao   = "Reunião"
    case email     = "E-mail"
    case visita    = "Visita"
    case followup  = "Follow-up"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .ligacao:  return "phone"
        case .reuniao:  return "person.2"
        case .email:    return "envelope"
        case .visita:   return "mappin.and.ellipse"
        case .followup: return "arrow.uturn.right"
        }
    }
}

struct Activity: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var kind: ActivityKind
    var company: String        // oportunidade relacionada
    var due: Date
    var done: Bool = false
}

// MARK: - Ponto de receita mensal (para gráficos)

struct RevenuePoint: Identifiable, Codable {
    var id: UUID = UUID()
    var month: String          // "Jan", "Fev", ...
    var closed: Double         // receita fechada no mês
    var target: Double         // meta do mês
}

// MARK: - Meta comercial

struct Goal: Identifiable, Codable {
    var id: UUID = UUID()
    var title: String
    var current: Double
    var target: Double
    var unit: GoalUnit
    var period: String         // ex.: "Jun/2026", "Q2 2026"

    var progress: Double {
        guard target > 0 else { return 0 }
        return min(current / target, 1.0)
    }
}

enum GoalUnit: String, Codable {
    case currency
    case count
    case percent

    func format(_ value: Double) -> String {
        switch self {
        case .currency: return value.asCompactCurrency
        case .count:    return String(Int(value.rounded()))
        case .percent:  return "\(Int(value.rounded()))%"
        }
    }
}

// MARK: - Formatação

extension Double {
    /// Formata como moeda BRL compacta: R$ 1,2 mi / R$ 320 mil.
    var asCompactCurrency: String {
        let absValue = abs(self)
        let sign = self < 0 ? "-" : ""
        switch absValue {
        case 1_000_000...:
            return "\(sign)R$ \(format(absValue / 1_000_000)) mi"
        case 1_000...:
            return "\(sign)R$ \(format(absValue / 1_000)) mil"
        default:
            return "\(sign)R$ \(format(absValue))"
        }
    }

    /// Moeda BRL completa: R$ 1.250.000.
    var asCurrency: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "BRL"
        formatter.maximumFractionDigits = 0
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: NSNumber(value: self)) ?? "R$ 0"
    }

    private func format(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.maximumFractionDigits = value < 10 ? 1 : 0
        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }
}
