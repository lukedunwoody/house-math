//
//  ExpectedValueOnboarding.swift
//  HouseMath
//
//  Created by Luke Dunwoody on 2026-11-12.
//

import SwiftUI

struct ExpectedValueOnboarding: View {
    let step: Int
    
    let texts = [
        """
        Expected value is the average amount you will win or lose per bet over time, calculated by multiplying each result by its probability and adding them together. This means a result with a low probability can outweigh a more likely one if the result is extreme enough.
        """,
        """
        Picture this as two rectangles: the width (x‑axis) represents probability, the height (y‑axis) represents the money won or lost, and the area shows how much that outcome changes the average.

        Notice how you can win more often than you lose and still lose money over time? That's because the expected value is below $0. That's the house edge.
        """
    ]
    
    var body: some View {
        VStack(spacing: 16) {
            ConceptCard(title: "Expected Value", content: texts[step])

            if step == 0 {
                Spacer()
            } else if step == 1 {
                ExpectedValueDemo()
            }
        }
    }
}

#Preview {
    ZStack {
        Color.background
            .ignoresSafeArea()
        
        ExpectedValueOnboarding(step: 1)
    }
}
