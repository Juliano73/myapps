//
//  GoalsView.swift
//  Nai Growth
//
//  Metas comerciais com acompanhamento de progresso.
//

import SwiftUI

struct GoalsView: View {
    @EnvironmentObject private var store: GrowthStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(store.goals) { goal in
                        GoalCard(goal: goal)
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Metas")
        }
    }
}

struct GoalCard: View {
    let goal: Goal

    private var reached: Bool { goal.progress >= 1 }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(goal.title).font(.subheadline.weight(.semibold))
                    Text(goal.period).font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                if reached {
                    Label("Atingida", systemImage: "checkmark.seal.fill")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.green)
                }
            }

            GoalProgressBar(progress: goal.progress,
                            tint: reached ? .green : Theme.brand)

            HStack {
                Text(goal.unit.format(goal.current))
                    .font(.headline)
                    .foregroundStyle(Theme.brandDark)
                Text("/ \(goal.unit.format(goal.target))")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(Int((goal.progress * 100).rounded()))%")
                    .font(.subheadline.weight(.bold))
            }
        }
        .cardStyle()
    }
}

#Preview {
    GoalsView()
        .environmentObject(GrowthStore())
}
