//
//  Theme.swift
//  Nai Growth
//
//  Paleta e estilos visuais inspirados na identidade da NAI
//  (verde de sustentabilidade / ESG / GRC).
//

import SwiftUI

enum Theme {
    /// Verde principal da marca NAI.
    static let brand = Color("BrandGreen")

    /// Verde escuro para cabeçalhos e ênfase.
    static let brandDark = Color(red: 0.09, green: 0.36, blue: 0.20)

    /// Tom de apoio (turquesa) para variação de gráficos.
    static let teal = Color(red: 0.10, green: 0.55, blue: 0.52)

    /// Âmbar para alertas / metas em atenção.
    static let amber = Color(red: 0.92, green: 0.62, blue: 0.18)

    /// Vermelho suave para variações negativas.
    static let danger = Color(red: 0.85, green: 0.27, blue: 0.27)

    /// Fundo dos cartões.
    static let card = Color(.secondarySystemGroupedBackground)

    /// Gradiente de destaque usado em cabeçalhos.
    static var brandGradient: LinearGradient {
        LinearGradient(
            colors: [brandDark, brand],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    /// Paleta sequencial para séries de gráficos.
    static let chartPalette: [Color] = [brand, teal, brandDark, amber]
}

// MARK: - Estilo de cartão reutilizável

struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}

extension View {
    /// Aplica o estilo de cartão padrão do app.
    func cardStyle() -> some View { modifier(CardModifier()) }
}
