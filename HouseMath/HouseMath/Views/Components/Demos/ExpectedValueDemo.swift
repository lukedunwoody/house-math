//
//  ExpectedValueDemo.swift
//  HouseMath
//
//  Created by Luke Dunwoody on 2026-12-06.
//

import SwiftUI
import UIKit

private struct OutcomesAmounts {
    var wAmount: Int
    var lAmount: Int
}

private struct WinProbabilitySlider: UIViewRepresentable {
    @Binding var winProbability: Int

    private let minimumProbability = 10
    private let maximumProbability = 90

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> UISlider {
        let slider = UISlider()

        slider.minimumValue = Float(minimumProbability)
        slider.maximumValue = Float(maximumProbability)
        slider.value = Float(winProbability)

        slider.minimumTrackTintColor = .systemGreen
        slider.maximumTrackTintColor = .systemRed
        slider.thumbTintColor = .white

        slider.addTarget(
            context.coordinator,
            action: #selector(Coordinator.valueChanged(_:)),
            for: .valueChanged
        )

        return slider
    }

    func updateUIView(_ slider: UISlider, context: Context) {
        context.coordinator.parent = self
        slider.value = Float(winProbability)
    }

    final class Coordinator: NSObject {
        var parent: WinProbabilitySlider

        init(_ parent: WinProbabilitySlider) {
            self.parent = parent
        }

        @objc func valueChanged(_ slider: UISlider) {
            parent.winProbability = Int(slider.value.rounded())
        }
    }
}

private func amountsFromExpectedValue(
    winDecimal: Double,
    totalBet: Int,
    expectedValue: Int
) -> OutcomesAmounts {
    
    let totalTimesProb = Int((Double(totalBet) * winDecimal).rounded())
    let lAmount = expectedValue - totalTimesProb
    
    return OutcomesAmounts(
        wAmount: totalBet + lAmount,
        lAmount: lAmount
    )
}

private struct OutcomeRectangle: View {
    let win: Bool
    let amount: Int
    let probability: Int
    let width: CGFloat
    let height: CGFloat

    @State private var labelSize: CGSize = .zero
    
    var rectColor: Color { win ? .green.opacity(0.5) : .red.opacity(0.5) }
    
    var rectangle: some View {
        Rectangle()
            .fill(rectColor)
            .strokeBorder(rectColor, style: StrokeStyle(lineWidth: 6))
            .glassEffect(.clear.tint(.glassPassive), in: Rectangle())
            .frame(width: width, height: height)
    }
    
    var scaled: Int { Int((Double(amount) * (Double(probability) / 100)).rounded()) }
    
    var label: some View {
        Text("\(amount < 0 ? "-$" : "$")\(abs(amount)) x \(probability)% = \(scaled < 0 ? "-$" : "$")\(abs(scaled))")
            .font(.system(size: 14))
            .onGeometryChange(for: CGSize.self) { proxy in
                proxy.size
            } action: { size in
                labelSize = size
            }
    }
    
    var body: some View {
        if (labelSize.height + 8) > height {
            VStack {
                if win { label } else { rectangle }
                if win { rectangle } else { label }
            }
        } else if (labelSize.width + 8) > width {
            HStack {
                if win { rectangle } else { label }
                if win { label } else { rectangle }
            }
        } else {
            ZStack {
                rectangle
                label
            }
        }
    }
}

private struct ExpectedValueChart: View {
    enum Mode {
        case changeExpectedValue(totalBet: Int = 100, expectedValue: Int = -5)
        case fixedPayout(winAmount: Int = 50, lossAmount: Int = -100)
    }

    let winProbability: Int
    let mode: Mode

    var winDecimal: Double { Double(winProbability) / 100 }
    
    init(winProbability: Int, mode: Mode = .changeExpectedValue()) {
        self.winProbability = winProbability
        self.mode = mode
    }

    var amounts: OutcomesAmounts {
        switch mode {
        case let .changeExpectedValue(totalBet, expectedValue):
            amountsFromExpectedValue(
                winDecimal: winDecimal,
                totalBet: totalBet,
                expectedValue: expectedValue
            )

        case let .fixedPayout(winAmount, lossAmount):
            OutcomesAmounts(wAmount: winAmount, lAmount: lossAmount)
        }
    }
    
    var totalBet: Int { amounts.wAmount - amounts.lAmount }
    
    var body: some View {
        VStack {
            GeometryReader { geometry in
                let containerWidth = geometry.size.width - 2.5
                let containerHeight = geometry.size.height / 2
                
                ZStack {
                    Rectangle()
                        .strokeBorder(.chart, lineWidth: 1)
                    
                    VStack(spacing: 0) {
                        OutcomeRectangle(
                            win: true,
                            amount: amounts.wAmount,
                            probability: winProbability,
                            width: max(0, winDecimal * containerWidth),
                            height: max(0, CGFloat(amounts.wAmount) / CGFloat(totalBet) * containerHeight)
                        )
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                        
                        Rectangle()
                            .fill(.chart)
                            .frame(height: 1)
                        
                        OutcomeRectangle(
                            win: false,
                            amount: amounts.lAmount,
                            probability: 100 - winProbability,
                            width: max(0, (1 - winDecimal) * containerWidth),
                            height: max(0, CGFloat(-amounts.lAmount) * containerHeight / CGFloat(totalBet))
                        )
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    }
                    .padding(1)
                }
            }
            
            let wScaled = Int((winDecimal * Double(amounts.wAmount)).rounded())
            let lScaled = Int(((1 - winDecimal) * Double(-amounts.lAmount)).rounded())
            let tScaled = wScaled - lScaled
            
            Text("$\(wScaled) - $\(lScaled) = \(tScaled < 0 ? "-$" : "$")\(abs(tScaled))")
                .foregroundStyle(.text)
                .monospacedDigit()
                .contentTransition(.numericText())
                .animation(.easeInOut(duration: 0.25), value: winProbability)
        }
    }
}

struct ExpectedValueDemo: View {
    @State private var winProbability = 50

    var body: some View {
        VStack(alignment: .leading) {
            Text("Win Probability")
                .font(.system(size: 14))
                .foregroundStyle(.text)

            HStack(spacing: 12) {
                Text("10%")
                    .foregroundStyle(.chart)

                WinProbabilitySlider(winProbability: $winProbability)

                Text("90%")
                    .foregroundStyle(.chart)
            }

            ExpectedValueChart(winProbability: winProbability)
        }
    }
}

#Preview {
    ZStack {
        Color.background
            .ignoresSafeArea()

        ExpectedValueDemo()
            .frame(height: 350)
            .padding(.horizontal, 16)
    }
}
