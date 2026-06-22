//
//  NaiGrowthApp.swift
//  Nai Growth
//
//  App de Crescimento Comercial da NAI — dashboard de KPIs, funil de vendas
//  (pipeline), oportunidades, atividades e metas.
//
//  Espelha o app Nai Growth Android (Expo/React Native v2.3.0): identidade
//  azul #005092, desbloqueio por Face ID e comandos de voz.
//

import SwiftUI

@main
struct NaiGrowthApp: App {
    @StateObject private var store = GrowthStore()
    @StateObject private var lock = AppLock()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ZStack {
                RootTabView()
                    .environmentObject(store)
                    .tint(Theme.brand)

                if lock.isLocked {
                    LockView()
                        .environmentObject(lock)
                        .transition(.opacity)
                }
            }
            .animation(.easeInOut, value: lock.isLocked)
        }
        .onChange(of: scenePhase) { _, phase in
            // Re-bloqueia ao sair do app (paridade com o comportamento mobile).
            if phase == .background { lock.lock() }
        }
    }
}
