//
//  LeadDetailView.swift
//  Nai Growth
//

import SwiftUI

struct LeadDetailView: View {
    @EnvironmentObject private var store: GrowthStore
    let lead: Lead

    /// Versão sempre atualizada a partir do store (para refletir avanços).
    private var current: Lead {
        store.leads.first(where: { $0.id == lead.id }) ?? lead
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                VStack(spacing: 8) {
                    Text(current.value.asCurrency)
                        .font(.system(size: 34, weight: .bold))
                    StageTag(stage: current.stage)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .cardStyle()

                if current.phone != nil || current.address != nil || current.linkedin != nil {
                    ContactActions(lead: current)
                        .padding(.vertical, 4)
                        .cardStyle()
                }

                infoCard
                forecastCard

                if current.stage != .fechamento {
                    Button {
                        withAnimation { store.advance(current) }
                    } label: {
                        Label("Avançar para o próximo estágio", systemImage: "arrow.right.circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.brand)
                    .controlSize(.large)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(current.company)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var infoCard: some View {
        VStack(spacing: 0) {
            DetailRow(label: "Contato", value: current.contact)
            Divider()
            DetailRow(label: "Segmento", value: current.segment.rawValue)
            Divider()
            DetailRow(label: "Origem", value: current.source.rawValue)
            Divider()
            DetailRow(label: "Responsável", value: current.owner)
            Divider()
            DetailRow(label: "Criado em", value: current.createdAt.formatted(date: .abbreviated, time: .omitted))
            if let next = current.nextActionAt {
                Divider()
                DetailRow(label: "Próxima ação", value: next.formatted(date: .abbreviated, time: .omitted))
            }
        }
        .cardStyle()
    }

    private var forecastCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Forecast")
            HStack {
                Text("Probabilidade")
                Spacer()
                Text("\(current.probability)%").bold()
            }
            GoalProgressBar(progress: Double(current.probability) / 100,
                            tint: current.stage.color)
            HStack {
                Text("Valor ponderado")
                Spacer()
                Text(current.weightedValue.asCurrency)
                    .bold()
                    .foregroundStyle(Theme.brandDark)
            }
            .font(.subheadline)
        }
        .cardStyle()
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    var body: some View {
        HStack {
            Text(label).foregroundStyle(.secondary)
            Spacer()
            Text(value).fontWeight(.medium).multilineTextAlignment(.trailing)
        }
        .font(.subheadline)
        .padding(.vertical, 10)
    }
}

#Preview {
    NavigationStack {
        LeadDetailView(lead: GrowthStore().leads[0])
            .environmentObject(GrowthStore())
    }
}
