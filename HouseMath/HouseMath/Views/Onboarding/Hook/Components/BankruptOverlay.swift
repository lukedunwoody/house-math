//
//  BankruptOverlay.swift
//  HouseMath
//
//  Created by Luke Dunwoody on 2026-12-06.
//

import SwiftUI

struct BankruptOverlay: View {
    let spinCount: Int
    let onContinue: () -> Void
    
    var overlayCotent: some View {
        VStack(spacing: 24) {
            VStack(spacing: 11) {
                Text("Bankrupt")
                    .font(.custom("Gelasio", size: 30))
                    .foregroundStyle(.red)
                
                VStack(alignment: .center, spacing: 17) {
                    Text("You lost all your money in \(Text("\(spinCount) spins.").bold())")
                    Text("This was a random simulation with similar odds to real slot machines.")
                    Text("The slot machine didn't take your money with luck, it used math.")
                }
                .padding(.horizontal, 36)
                .multilineTextAlignment(.center)
                .foregroundStyle(.text)
            }
            
            ContinueButton(
                text: "See how the math works ->",
                action: onContinue
            )
            .padding(.horizontal, 16)
        }
        .padding(.top, 24)
        .padding(.bottom, 24+34)
        .glassEffect(
            .clear.tint(.glassPassive),
            in: UnevenRoundedRectangle(
                topLeadingRadius: 48,
                bottomLeadingRadius: 64,
                bottomTrailingRadius: 64,
                topTrailingRadius: 48,
                style: .continuous
            )
        )
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color.black
                .opacity(0.75)
                .ignoresSafeArea()
            
            overlayCotent
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    ZStack {
        Color.background
            .ignoresSafeArea()
        
        BankruptOverlay(spinCount: 2000, onContinue: {})
    }
}
