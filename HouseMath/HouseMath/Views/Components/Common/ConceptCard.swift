//
//  ConceptCard.swift
//  HouseMath
//
//  Created by Luke Dunwoody on 2026-12-08.
//

import SwiftUI

struct ConceptCard: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(spacing: 8) {
            Text(title)
                .font(.custom("Gelasio", size: 30))
                .foregroundStyle(.accent)
                .contentTransition(.opacity)
            
            Text(content)
                .font(.system(size: 16))
                .foregroundStyle(.text)
                .lineSpacing(1)
                .contentTransition(.opacity)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .glassEffect(.clear.tint(.glassPassive), in: RoundedRectangle(cornerRadius: 12))
        .animation(.easeInOut(duration: 0.4), value: title)
        .animation(.easeInOut(duration: 0.4), value: content)
    }
}

private struct ConceptCardPreview: View {
    private static let texts = [
        """
        Picture this as two rectangles: the width (x‑axis) represents probability, the height (y‑axis) represents the money won or lost, and the area shows how much that outcome changes the average.

        Notice how you can win more often than you lose and still lose money over time? That's because the expected value is below $0. That's the house edge.
        """,
        """
        Expected value is the average amount you will win or lose per bet over time, calculated by multiplying each result by its probability and adding them together. This means a result with a low probability can outweigh a more likely one if the result is extreme enough.
        """
    ]
    @State private var text = Self.texts[0]

    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()

            ConceptCard(
                title: "Expected Value",
                content: text
            )
            .padding(16)
        }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(5))
                guard !Task.isCancelled else { return }
                text = text == Self.texts[0] ? Self.texts[1] : Self.texts[0]
            }
        }
    }
}

#Preview {
    ConceptCardPreview()
}
