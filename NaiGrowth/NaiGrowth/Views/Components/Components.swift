//
//  Components.swift
//  Nai Growth
//
//  Pequenos componentes de UI reutilizados pelas telas.
//

import SwiftUI

// MARK: - Cartão de KPI

struct KPICard: View {
    let title: String
    let value: String
    var delta: Double? = nil          // variação relativa (-0.12 = -12%)
    var systemImage: String
    var tint: Color = Theme.brand

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: systemImage)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(tint)
                    .frame(width: 34, height: 34)
                    .background(tint.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                Spacer()
                if let delta {
                    DeltaBadge(delta: delta)
                }
            }
            Text(value)
                .font(.title2.bold())
                .minimumScaleFactor(0.6)
                .lineLimit(1)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardStyle()
    }
}

// MARK: - Selo de variação percentual

struct DeltaBadge: View {
    let delta: Double

    private var isUp: Bool { delta >= 0 }

    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: isUp ? "arrow.up.right" : "arrow.down.right")
            Text("\(abs(Int((delta * 100).rounded())))%")
        }
        .font(.caption2.bold())
        .foregroundStyle(isUp ? .green : Theme.danger)
        .padding(.horizontal, 7)
        .padding(.vertical, 3)
        .background((isUp ? Color.green : Theme.danger).opacity(0.15))
        .clipShape(Capsule())
    }
}

// MARK: - Cabeçalho de seção

struct SectionHeader: View {
    let title: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
            Spacer()
            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .font(.subheadline)
            }
        }
    }
}

// MARK: - Barra de progresso de meta

struct GoalProgressBar: View {
    let progress: Double      // 0...1
    var tint: Color = Theme.brand

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.gray.opacity(0.18))
                Capsule()
                    .fill(progress >= 1 ? AnyShapeStyle(Theme.brandGradient)
                                        : AnyShapeStyle(tint))
                    .frame(width: max(8, geo.size.width * min(progress, 1)))
            }
        }
        .frame(height: 10)
    }
}

// MARK: - Etiqueta de estágio do funil

struct StageTag: View {
    let stage: PipelineStage

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: stage.systemImage)
            Text(stage.rawValue)
        }
        .font(.caption2.weight(.semibold))
        .foregroundStyle(stage.color)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(stage.color.opacity(0.14))
        .clipShape(Capsule())
    }
}
