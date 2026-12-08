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
    
    @State private var blackOpacity = 0.0
    @State private var showContent = false
    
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
            .clear.tint(.glassPassive.opacity(0.8)),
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
                .opacity(blackOpacity)
                .ignoresSafeArea()
                .onAppear {
                    withAnimation(.easeIn(duration: 0.7)) {
                        blackOpacity = 0.4
                    } completion: {
                        withAnimation(.easeOut(duration: 0.4)) {
                            blackOpacity = 0.6
                        }
                        
                        withAnimation(.spring(duration: 0.55)) {
                            showContent = true
                        }
                    }
                }
            
            ZStack {
                if showContent {
                    overlayCotent
                        .ignoresSafeArea(edges: .bottom)
                        .transition(.move(edge: .bottom))
                }
            }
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
