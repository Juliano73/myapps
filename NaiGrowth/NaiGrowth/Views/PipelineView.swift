//
//  PipelineView.swift
//  Nai Growth
//
//  Funil de vendas: leads agrupados por estágio, com totais e avanço
//  de etapa.
//

import SwiftUI

struct PipelineView: View {
    @EnvironmentObject private var store: GrowthStore

    var body: some View {
        NavigationStack {
            List {
                ForEach(PipelineStage.allCases) { stage in
                    Section {
                        let leads = store.leads(in: stage)
                        if leads.isEmpty {
                            Text("Nenhum lead neste estágio")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(leads) { lead in
                                NavigationLink(value: lead) {
                                    PipelineRow(lead: lead)
                                }
                                .swipeActions(edge: .trailing) {
                                    if stage != .fechamento {
                                        Button {
                                            withAnimation { store.advance(lead) }
                                        } label: {
                                            Label("Avançar", systemImage: "arrow.right.circle")
                                        }
                                        .tint(Theme.brand)
                                    }
                                }
                            }
                        }
                    } header: {
                        HStack {
                            StageTag(stage: stage)
                            Spacer()
                            Text(store.value(in: stage).asCompactCurrency)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Funil")
            .navigationDestination(for: Lead.self) { LeadDetailView(lead: $0) }
        }
    }
}

struct PipelineRow: View {
    let lead: Lead

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(lead.company)
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Text(lead.value.asCompactCurrency)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.brandDark)
            }
            HStack(spacing: 8) {
                Text(lead.segment.rawValue)
                    .font(.caption2)
                    .padding(.horizontal, 6).padding(.vertical, 2)
                    .background(Color.gray.opacity(0.15))
                    .clipShape(Capsule())
                Text("\(lead.probability)% prob.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(lead.owner)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    PipelineView()
        .environmentObject(GrowthStore())
}
