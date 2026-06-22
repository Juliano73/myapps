//
//  LeadsView.swift
//  Nai Growth
//
//  Lista pesquisável de leads, com filtro por estágio e cadastro de
//  novos leads.
//

import SwiftUI

struct LeadsView: View {
    @EnvironmentObject private var store: GrowthStore
    @State private var search = ""
    @State private var stageFilter: PipelineStage?
    @State private var showingNew = false

    private var filtered: [Lead] {
        store.leads.filter { lead in
            (stageFilter == nil || lead.stage == stageFilter) &&
            (search.isEmpty ||
             lead.company.localizedCaseInsensitiveContains(search) ||
             lead.contact.localizedCaseInsensitiveContains(search) ||
             lead.owner.localizedCaseInsensitiveContains(search))
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                filterBar
                List {
                    ForEach(filtered) { lead in
                        NavigationLink(value: lead) {
                            LeadRow(lead: lead)
                        }
                    }
                }
                .listStyle(.plain)
                .overlay {
                    if filtered.isEmpty {
                        ContentUnavailableView("Nenhum lead encontrado",
                                               systemImage: "magnifyingglass",
                                               description: Text("Ajuste a busca ou o filtro."))
                    }
                }
            }
            .navigationTitle("Oportunidades")
            .searchable(text: $search, prompt: "Buscar empresa, contato ou responsável")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showingNew = true } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationDestination(for: Lead.self) { LeadDetailView(lead: $0) }
            .sheet(isPresented: $showingNew) { NewLeadView() }
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(label: "Todos", isOn: stageFilter == nil) { stageFilter = nil }
                ForEach(PipelineStage.allCases) { stage in
                    FilterChip(label: stage.rawValue,
                               isOn: stageFilter == stage,
                               tint: stage.color) {
                        stageFilter = (stageFilter == stage) ? nil : stage
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
}

struct FilterChip: View {
    let label: String
    let isOn: Bool
    var tint: Color = Theme.brand
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 12).padding(.vertical, 7)
                .background(isOn ? tint : Color.gray.opacity(0.15))
                .foregroundStyle(isOn ? .white : .primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

struct LeadRow: View {
    let lead: Lead

    var body: some View {
        HStack(spacing: 12) {
            Text(initials(lead.company))
                .font(.caption.bold())
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(lead.stage.color.gradient)
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(lead.company).font(.subheadline.weight(.semibold))
                Text(lead.contact).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text(lead.value.asCompactCurrency)
                    .font(.subheadline.weight(.semibold))
                StageTag(stage: lead.stage)
            }
        }
        .padding(.vertical, 4)
    }

    private func initials(_ name: String) -> String {
        let parts = name.split(separator: " ").prefix(2)
        return parts.compactMap { $0.first }.map(String.init).joined().uppercased()
    }
}

#Preview {
    LeadsView()
        .environmentObject(GrowthStore())
}
