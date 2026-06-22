//
//  ActivitiesView.swift
//  Nai Growth
//
//  Agenda de atividades comerciais ligadas às oportunidades.
//

import SwiftUI

struct ActivitiesView: View {
    @EnvironmentObject private var store: GrowthStore

    private var pending: [Activity] { store.upcomingActivities }
    private var done: [Activity] { store.activities.filter(\.done) }

    var body: some View {
        NavigationStack {
            List {
                Section("Pendentes") {
                    if pending.isEmpty {
                        Text("Nenhuma atividade pendente 🎉")
                            .font(.caption).foregroundStyle(.secondary)
                    } else {
                        ForEach(pending) { ActivityRow(activity: $0) }
                    }
                }
                if !done.isEmpty {
                    Section("Concluídas") {
                        ForEach(done) { ActivityRow(activity: $0) }
                    }
                }
            }
            .navigationTitle("Atividades")
        }
    }
}

struct ActivityRow: View {
    @EnvironmentObject private var store: GrowthStore
    let activity: Activity

    private var overdue: Bool { !activity.done && activity.due < Date() }

    var body: some View {
        HStack(spacing: 12) {
            Button {
                withAnimation { store.toggle(activity) }
            } label: {
                Image(systemName: activity.done ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(activity.done ? Theme.brand : .secondary)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 3) {
                Text(activity.title)
                    .font(.subheadline.weight(.medium))
                    .strikethrough(activity.done)
                HStack(spacing: 6) {
                    Label(activity.kind.rawValue, systemImage: activity.kind.systemImage)
                    Text("·")
                    Text(activity.company)
                }
                .font(.caption2)
                .foregroundStyle(.secondary)
            }
            Spacer()
            Text(activity.due, format: .dateTime.day().month())
                .font(.caption.weight(.semibold))
                .foregroundStyle(overdue ? Theme.danger : .secondary)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    ActivitiesView().environmentObject(GrowthStore())
}
