//
//  NaiGrowthApp.swift
//  Nai Growth
//
//  App de Crescimento Comercial da NAI — dashboard de KPIs,
//  funil de vendas (pipeline), gestão de leads e metas.
//

import SwiftUI

@main
struct NaiGrowthApp: App {
    @StateObject private var store = GrowthStore()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(store)
                .tint(Theme.brand)
        }
    }
}
