//
//  VoiceCommandSheet.swift
//  Nai Growth
//
//  Affordance de comandos de voz, espelhando o recurso de microfone do app
//  Android (expo-av). A captura/transcrição real será plugada à camada de
//  áudio; aqui ficam a UI e os comandos sugeridos.
//

import SwiftUI

struct VoiceCommandSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var listening = false

    private let suggestions = [
        "Mostrar funil de vendas",
        "Nova oportunidade",
        "Atividades de hoje",
        "Receita do mês",
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                Spacer()

                ZStack {
                    Circle()
                        .fill(Theme.brand.opacity(listening ? 0.25 : 0.12))
                        .frame(width: 150, height: 150)
                        .scaleEffect(listening ? 1.1 : 1.0)
                        .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true),
                                   value: listening)
                    Image(systemName: listening ? "waveform" : "mic.fill")
                        .font(.system(size: 52, weight: .bold))
                        .foregroundStyle(Theme.brand)
                }

                Text(listening ? "Ouvindo…" : "Toque para falar")
                    .font(.headline)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Experimente dizer:")
                        .font(.caption).foregroundStyle(.secondary)
                    ForEach(suggestions, id: \.self) { s in
                        Label(s, systemImage: "quote.bubble")
                            .font(.subheadline)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .cardStyle()

                Spacer()

                Button {
                    listening.toggle()
                } label: {
                    Label(listening ? "Parar" : "Iniciar", systemImage: listening ? "stop.fill" : "mic.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(Theme.brand)
                .controlSize(.large)
            }
            .padding()
            .navigationTitle("Comando de voz")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Fechar") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    VoiceCommandSheet()
}
