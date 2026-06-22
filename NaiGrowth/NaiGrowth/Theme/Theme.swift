//
//  Theme.swift
//  Nai Growth
//
//  Paleta e estilos visuais extraídos do app Nai Growth (Android v2.3.0):
//  azul institucional #005092 / #023c69 e as cores das barras do logo
//  (vermelho, âmbar e azul).
//

import SwiftUI

enum Theme {
    /// Azul principal da marca NAI Growth — #005092.
    static let brand = Color("BrandBlue")

    /// Azul escuro para cabeçalhos e ênfase — #023c69.
    static let brandDark = Color(red: 0.008, green: 0.235, blue: 0.412)

    /// Cores das barras do logo (gráfico de crescimento).
    static let barRed   = Color(red: 0.85, green: 0.13, blue: 0.13)
    static let barAmber = Color(red: 0.96, green: 0.66, blue: 0.18)
    static let barBlue  = Color(red: 0.10, green: 0.20, blue: 0.85)

    /// Tom de apoio (azul claro) para variação de gráficos.
    static let accentLight = Color(red: 0.16, green: 0.52, blue: 0.78)

    /// Vermelho suave para variações negativas.
    static let danger = barRed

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

    /// Paleta sequencial para séries de gráficos (espelha as barras do logo).
    static let chartPalette: [Color] = [brand, barBlue, barAmber, barRed]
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
