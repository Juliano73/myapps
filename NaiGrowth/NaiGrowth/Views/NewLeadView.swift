//
//  NewLeadView.swift
//  Nai Growth
//
//  Formulário de cadastro de novo lead/oportunidade.
//

import SwiftUI

struct NewLeadView: View {
    @EnvironmentObject private var store: GrowthStore
    @Environment(\.dismiss) private var dismiss

    @State private var company = ""
    @State private var contact = ""
    @State private var segment: Segment = .grc
    @State private var source: LeadSource = .inbound
    @State private var stage: PipelineStage = .prospeccao
    @State private var owner = ""
    @State private var value: Double = 100_000
    @State private var probability = 25.0

    private var isValid: Bool {
        !company.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Empresa") {
                    TextField("Nome da empresa", text: $company)
                    TextField("Contato", text: $contact)
                    TextField("Responsável comercial", text: $owner)
                }

                Section("Classificação") {
                    Picker("Segmento", selection: $segment) {
                        ForEach(Segment.allCases) { Text($0.rawValue).tag($0) }
                    }
                    Picker("Origem", selection: $source) {
                        ForEach(LeadSource.allCases) { Text($0.rawValue).tag($0) }
                    }
                    Picker("Estágio", selection: $stage) {
                        ForEach(PipelineStage.allCases) { Text($0.rawValue).tag($0) }
                    }
                }

                Section("Negócio") {
                    VStack(alignment: .leading) {
                        Text("Valor estimado: \(value.asCurrency)")
                        Slider(value: $value, in: 20_000...2_000_000, step: 20_000)
                    }
                    VStack(alignment: .leading) {
                        Text("Probabilidade: \(Int(probability))%")
                        Slider(value: $probability, in: 0...100, step: 5)
                    }
                }
            }
            .navigationTitle("Novo Lead")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") { save() }
                        .disabled(!isValid)
                }
            }
        }
    }

    private func save() {
        let lead = Lead(
            company: company.trimmingCharacters(in: .whitespaces),
            contact: contact.isEmpty ? "—" : contact,
            segment: segment,
            source: source,
            stage: stage,
            value: value,
            probability: stage == .fechamento ? 100 : Int(probability),
            owner: owner.isEmpty ? "—" : owner,
            createdAt: Date(),
            nextActionAt: nil
        )
        store.addLead(lead)
        dismiss()
    }
}

#Preview {
    NewLeadView()
        .environmentObject(GrowthStore())
}
