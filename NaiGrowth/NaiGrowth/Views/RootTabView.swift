//
//  RootTabView.swift
//  Nai Growth
//

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Dashboard", systemImage: "chart.line.uptrend.xyaxis") }

            PipelineView()
                .tabItem { Label("Funil", systemImage: "line.3.horizontal.decrease.circle") }

            LeadsView()
                .tabItem { Label("Oportunidades", systemImage: "briefcase") }

            ActivitiesView()
                .tabItem { Label("Atividades", systemImage: "checklist") }

            GoalsView()
                .tabItem { Label("Metas", systemImage: "target") }
        }
    }
}

#Preview {
    RootTabView()
        .environmentObject(GrowthStore())
}
