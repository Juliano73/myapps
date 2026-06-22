//
//  GrowthStore.swift
//  Nai Growth
//
//  Fonte de dados observável do app. Hoje usa dados de exemplo em memória;
//  o ponto de extensão natural é trocar `loadSampleData()` por um serviço
//  remoto (API NAI / CRM) mantendo a mesma interface.
//

import Foundation
import Combine

@MainActor
final class GrowthStore: ObservableObject {
    @Published var leads: [Lead] = []
    @Published var revenue: [RevenuePoint] = []
    @Published var goals: [Goal] = []
    @Published var activities: [Activity] = []

    init() {
        loadSampleData()
    }

    // MARK: - Métricas derivadas (dashboard)

    /// Receita fechada acumulada no ano.
    var closedRevenue: Double {
        revenue.reduce(0) { $0 + $1.closed }
    }

    /// Meta acumulada no ano.
    var revenueTarget: Double {
        revenue.reduce(0) { $0 + $1.target }
    }

    /// Percentual de atingimento da meta anual (0–1+).
    var targetAttainment: Double {
        guard revenueTarget > 0 else { return 0 }
        return closedRevenue / revenueTarget
    }

    /// Forecast ponderado do pipeline aberto (exclui fechamento).
    var weightedPipeline: Double {
        openLeads.reduce(0) { $0 + $1.weightedValue }
    }

    /// Valor total bruto do pipeline aberto.
    var totalPipeline: Double {
        openLeads.reduce(0) { $0 + $1.value }
    }

    /// Leads ainda em aberto (não fechados).
    var openLeads: [Lead] {
        leads.filter { $0.stage != .fechamento }
    }

    /// Quantidade de negócios fechados.
    var closedDeals: [Lead] {
        leads.filter { $0.stage == .fechamento }
    }

    /// Ticket médio dos negócios fechados.
    var averageTicket: Double {
        guard !closedDeals.isEmpty else { return 0 }
        return closedDeals.reduce(0) { $0 + $1.value } / Double(closedDeals.count)
    }

    /// Taxa de conversão: fechados / total de leads.
    var conversionRate: Double {
        guard !leads.isEmpty else { return 0 }
        return Double(closedDeals.count) / Double(leads.count)
    }

    /// Leads agrupados por estágio do funil, na ordem do funil.
    func leads(in stage: PipelineStage) -> [Lead] {
        leads.filter { $0.stage == stage }
            .sorted { $0.value > $1.value }
    }

    /// Soma do valor por estágio.
    func value(in stage: PipelineStage) -> Double {
        leads(in: stage).reduce(0) { $0 + $1.value }
    }

    // MARK: - Mutações

    func addLead(_ lead: Lead) {
        leads.insert(lead, at: 0)
    }

    /// Próximas atividades pendentes, ordenadas por vencimento.
    var upcomingActivities: [Activity] {
        activities.filter { !$0.done }.sorted { $0.due < $1.due }
    }

    func toggle(_ activity: Activity) {
        guard let idx = activities.firstIndex(where: { $0.id == activity.id }) else { return }
        activities[idx].done.toggle()
    }

    func advance(_ lead: Lead) {
        guard let idx = leads.firstIndex(where: { $0.id == lead.id }) else { return }
        let nextOrder = leads[idx].stage.order + 1
        if let next = PipelineStage.allCases.first(where: { $0.order == nextOrder }) {
            leads[idx].stage = next
            if next == .fechamento {
                leads[idx].probability = 100
            }
        }
    }

    // MARK: - Dados de exemplo

    private func loadSampleData() {
        let cal = Calendar.current
        let now = Date()
        func daysAgo(_ d: Int) -> Date { cal.date(byAdding: .day, value: -d, to: now) ?? now }
        func daysAhead(_ d: Int) -> Date { cal.date(byAdding: .day, value: d, to: now) ?? now }

        leads = [
            Lead(company: "São Martinho", contact: "Diretoria de Operações", segment: .iot,
                 source: .indicacao, stage: .negociacao, value: 1_250_000, probability: 70,
                 owner: "Juliano", createdAt: daysAgo(42), nextActionAt: daysAhead(3),
                 phone: "+5516999990001", address: "Pradópolis, SP",
                 linkedin: "https://www.linkedin.com/company/sao-martinho"),
            Lead(company: "Raízen", contact: "Time de Pricing", segment: .iot,
                 source: .outbound, stage: .proposta, value: 980_000, probability: 55,
                 owner: "Yasmim", createdAt: daysAgo(30), nextActionAt: daysAhead(5),
                 phone: "+5511999990002", address: "São Paulo, SP",
                 linkedin: "https://www.linkedin.com/company/raizen"),
            Lead(company: "BASF", contact: "Sustentabilidade", segment: .esg,
                 source: .eventos, stage: .qualificacao, value: 640_000, probability: 35,
                 owner: "Gerson", createdAt: daysAgo(18), nextActionAt: daysAhead(2),
                 phone: "+5511999990003", address: "São Bernardo do Campo, SP",
                 linkedin: "https://www.linkedin.com/company/basf"),
            Lead(company: "Simbiose Ambiental", contact: "Parceria estratégica", segment: .esg,
                 source: .parceria, stage: .negociacao, value: 720_000, probability: 65,
                 owner: "Juliano", createdAt: daysAgo(55), nextActionAt: daysAhead(7)),
            Lead(company: "CVC", contact: "Reavaliação de terceiros", segment: .grc,
                 source: .inbound, stage: .proposta, value: 410_000, probability: 50,
                 owner: "Patrícia", createdAt: daysAgo(25), nextActionAt: daysAhead(4)),
            Lead(company: "Evox", contact: "Datasheet técnico", segment: .consultoria,
                 source: .outbound, stage: .prospeccao, value: 180_000, probability: 20,
                 owner: "Yasmim", createdAt: daysAgo(9), nextActionAt: daysAhead(1)),
            Lead(company: "Gatua", contact: "Compliance corporativo", segment: .grc,
                 source: .inbound, stage: .prospeccao, value: 220_000, probability: 25,
                 owner: "Gerson", createdAt: daysAgo(12), nextActionAt: daysAhead(6)),
            Lead(company: "IBM Cognos (Conector)", contact: "Analytics", segment: .consultoria,
                 source: .indicacao, stage: .qualificacao, value: 300_000, probability: 40,
                 owner: "Juliano", createdAt: daysAgo(21), nextActionAt: daysAhead(8)),
            Lead(company: "ServiceNow PIMS", contact: "Migração & integração", segment: .grc,
                 source: .outbound, stage: .fechamento, value: 850_000, probability: 100,
                 owner: "Patrícia", createdAt: daysAgo(80), nextActionAt: nil),
            Lead(company: "RIS (Conector)", contact: "Escopo técnico", segment: .iot,
                 source: .inbound, stage: .fechamento, value: 460_000, probability: 100,
                 owner: "Gerson", createdAt: daysAgo(95), nextActionAt: nil),
            Lead(company: "Cliente ESG Confidencial", contact: "Programa GRC", segment: .esg,
                 source: .eventos, stage: .fechamento, value: 540_000, probability: 100,
                 owner: "Yasmim", createdAt: daysAgo(110), nextActionAt: nil),
        ]

        revenue = [
            RevenuePoint(month: "Jan", closed: 320_000, target: 400_000),
            RevenuePoint(month: "Fev", closed: 410_000, target: 400_000),
            RevenuePoint(month: "Mar", closed: 380_000, target: 450_000),
            RevenuePoint(month: "Abr", closed: 520_000, target: 450_000),
            RevenuePoint(month: "Mai", closed: 610_000, target: 500_000),
            RevenuePoint(month: "Jun", closed: 470_000, target: 500_000),
        ]

        activities = [
            Activity(title: "Apresentar proposta comercial", kind: .reuniao,
                     company: "São Martinho", due: daysAhead(1)),
            Activity(title: "Ligar para alinhar pricing", kind: .ligacao,
                     company: "Raízen", due: daysAhead(2)),
            Activity(title: "Enviar datasheet técnico", kind: .email,
                     company: "BASF", due: daysAhead(2)),
            Activity(title: "Visita técnica de escopo", kind: .visita,
                     company: "Simbiose Ambiental", due: daysAhead(4)),
            Activity(title: "Follow-up pós-reunião", kind: .followup,
                     company: "CVC", due: daysAgo(1)),
        ]

        goals = [
            Goal(title: "Receita fechada no mês", current: 470_000, target: 500_000,
                 unit: .currency, period: "Jun/2026"),
            Goal(title: "Novos leads qualificados", current: 14, target: 20,
                 unit: .count, period: "Jun/2026"),
            Goal(title: "Taxa de conversão", current: 27, target: 35,
                 unit: .percent, period: "Q2 2026"),
            Goal(title: "Receita do trimestre", current: 1_600_000, target: 1_500_000,
                 unit: .currency, period: "Q2 2026"),
        ]
    }
}
