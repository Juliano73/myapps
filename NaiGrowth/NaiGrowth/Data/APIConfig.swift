//
//  APIConfig.swift
//  Nai Growth
//
//  Configuração do backend, extraída do app Android (Nai Growth v2.3.0).
//  Hoje o app usa dados de exemplo em memória (GrowthStore); este arquivo
//  centraliza o endpoint para quando a camada de rede for plugada.
//

import Foundation

enum APIConfig {
    /// Base da API do Nai Growth (mesmo backend do app mobile).
    static let baseURL = URL(string: "https://social.myncc.com.br/api")!

    /// Caminhos conhecidos (a expandir conforme a integração).
    enum Path {
        static let opportunities = "opportunities"
        static let activities    = "activities"
        static let pushToken     = "v1/auth/push-token"
    }
}
