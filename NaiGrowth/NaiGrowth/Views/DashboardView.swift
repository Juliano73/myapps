//
//  DashboardView.swift
//  Nai Growth
//
//  Visão geral do crescimento comercial: KPIs, receita x meta e
//  resumo do funil.
//

import SwiftUI
import Charts

struct DashboardView: View {
    @EnvironmentObject private var store: GrowthStore

    private let columns = [GridItem(.flexible(), spacing: 14),
                           GridItem(.flexible(), spacing: 14)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    header

                    LazyVGrid(columns: columns, spacing: 14) {
                        KPICard(title: "Receita fechada (ano)",
                                value: store.closedRevenue.asCompactCurrency,
                                delta: 0.18,
                                systemImage: "dollarsign.circle",
                                tint: Theme.brand)
                        KPICard(title: "Forecast do pipeline",
                                value: store.weightedPipeline.asCompactCurrency,
                                delta: 0.09,
                                systemImage: "chart.bar",
                                tint: Theme.teal)
                        KPICard(title: "Taxa de conversão",
                                value: "\(Int((store.conversionRate * 100).rounded()))%",
                                delta: -0.04,
                                systemImage: "arrow.triangle.swap",
                                tint: Theme.amber)
                        KPICard(title: "Ticket médio",
                                value: store.averageTicket.asCompactCurrency,
                                delta: 0.12,
                                systemImage: "tag",
                                tint: Theme.brandDark)
                    }

                    revenueChart
                    pipelineSummary
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Nai Growth")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    // MARK: - Cabeçalho com atingimento da meta anual

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Atingimento da meta anual")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.white.opacity(0.9))
            HStack(alignment: .firstTextBaseline) {
                Text("\(Int((store.targetAttainment * 100).rounded()))%")
                    .font(.system(size: 44, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
                VStack(alignment: .trailing) {
                    Text(store.closedRevenue.asCompactCurrency)
                        .font(.headline).foregroundStyle(.white)
                    Text("de \(store.revenueTarget.asCompactCurrency)")
                        .font(.caption).foregroundStyle(.white.opacity(0.8))
                }
            }
            GoalProgressBar(progress: store.targetAttainment, tint: .white)
        }
        .padding(18)
        .background(Theme.brandGradient)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    // MARK: - Gráfico receita x meta

    private var revenueChart: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Receita x Meta")
            Chart {
                ForEach(store.revenue) { point in
                    BarMark(
                        x: .value("Mês", point.month),
                        y: .value("Fechado", point.closed)
                    )
                    .foregroundStyle(Theme.brand.gradient)
                    .cornerRadius(6)

                    LineMark(
                        x: .value("Mês", point.month),
                        y: .value("Meta", point.target)
                    )
                    .foregroundStyle(Theme.amber)
                    .lineStyle(StrokeStyle(lineWidth: 2, dash: [5, 4]))
                    .symbol(.circle)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { value in
                    AxisGridLine()
                    AxisValueLabel {
                        if let v = value.as(Double.self) {
                            Text(v.asCompactCurrency)
                        }
                    }
                }
            }
            .frame(height: 220)

            HStack(spacing: 16) {
                LegendDot(color: Theme.brand, label: "Fechado")
                LegendDot(color: Theme.amber, label: "Meta")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .cardStyle()
    }

    // MARK: - Resumo do funil

    private var pipelineSummary: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(title: "Funil de vendas")
            ForEach(PipelineStage.allCases) { stage in
                let count = store.leads(in: stage).count
                let total = store.value(in: stage)
                HStack {
                    StageTag(stage: stage)
                    Spacer()
                    Text("\(count) deals")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(total.asCompactCurrency)
                        .font(.subheadline.weight(.semibold))
                        .frame(width: 90, alignment: .trailing)
                }
            }
        }
        .cardStyle()
    }
}

private struct LegendDot: View {
    let color: Color
    let label: String
    var body: some View {
        HStack(spacing: 5) {
            Circle().fill(color).frame(width: 9, height: 9)
            Text(label)
        }
    }
}

#Preview {
    DashboardView()
        .environmentObject(GrowthStore())
}
