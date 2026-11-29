//
//  BalanceChart.swift
//  HouseMath
//
//  Created by Luke Dunwoody on 2026-11-27.
//

import SwiftUI
import Charts

struct DataPoint: Identifiable {
    let id = UUID()
    let spinNumber: Int
    let balance: Double
}

struct BalanceChart: View {
    let balanceHistory: [Double]
    private let data: [DataPoint]

    init(balanceHistory: [Double]) {
        self.balanceHistory = balanceHistory
        self.data = Self.convertBalanceToData(balanceHistory: balanceHistory)
    }

    private static func convertBalanceToData(balanceHistory: [Double]) -> [DataPoint] {
        var data: [DataPoint] = []

        for i in 0..<balanceHistory.count {
            data.append(DataPoint(spinNumber: i, balance: balanceHistory[i]))
        }

        return data
    }

    var body: some View {
        Chart {
            ForEach(data) { point in
                LineMark(
                    x: .value("Spin Number", point.spinNumber),
                    y: .value("Balance", point.balance)
                )
                .foregroundStyle(.red)
                .lineStyle(StrokeStyle(lineWidth: 4))
                .interpolationMethod(.monotone)

                AreaMark(
                    x: .value("Spin Number", point.spinNumber),
                    y: .value("Balance", point.balance)
                )
                .foregroundStyle(
                    .linearGradient(
                        colors: [.red.opacity(0.3), .clear],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .lineStyle(StrokeStyle(lineWidth: 4))
                .interpolationMethod(.monotone)
            }
        }
        .chartXAxis() {
            AxisMarks(position: .bottom) { value in
                let isOuter = value.index == 0 || value.index == value.count - 1

                let stroke = StrokeStyle(
                    lineWidth: 0.5,
                    dash: isOuter ? [] : [2, 3]
                )

                AxisTick(stroke: stroke)
                    .foregroundStyle(.text)
                AxisGridLine(stroke: stroke)
                    .foregroundStyle(.text)
                AxisValueLabel("\(value.as(Int.self) ?? 0) Spins")
                    .foregroundStyle(.text)
            }
        }
        .chartYAxis() {
            AxisMarks(position: .leading) {
                AxisGridLine()
                    .foregroundStyle(.text)
            }
        }
        .chartXScale(domain: 0...Config.Hook.spinsDomain)
        .chartYScale(domain: 0...Config.Hook.takeProfit)
    }
}

func generateDummyData(startBalance: Double) -> [Double] {
    let winAmount = Config.Hook.winAmount
    let loseAmount = Config.Hook.loseAmount

    var balance = startBalance
    var dummyHistory = [balance]

    for i in 1...2000 {
        if balance < 5 {
            dummyHistory.append(0)
            break
        } else if balance > 995 {
            dummyHistory.append(1000)
            break
        }
        
        let win = 0 == Int.random(in: 0...2)
        balance += win ? winAmount : loseAmount
        dummyHistory.append(balance)
    }

    return dummyHistory
}

#Preview {
    var balanceHistory: [Double] = generateDummyData(startBalance: 500)

    ZStack {
        Color.background
            .ignoresSafeArea()

        BalanceChart(balanceHistory: balanceHistory)
            .frame(width: 344, height: 200)
    }
}
