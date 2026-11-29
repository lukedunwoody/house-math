//
//  HookView.swift
//  HouseMath
//
//  Created by Luke Dunwoody on 2026-11-12.
//

import SwiftUI

struct HookView: View {
    let onContinue: () -> Void

    @State private var stage = 1

    @State private var demoBalance: Double = Config.Hook.startBalance

    @State private var balanceHistory = [Config.Hook.startBalance]
    @State private var spinHistoryAmounts: [Double?] = [nil, nil, nil]

    @State private var mainTransitionProgress = 0.0

    @State private var spinning = false
    @State private var autoSpinning = false

    private let winSpin = Int.random(in: 1...3)
    private let winAutoSpin = Int.random(in: 4...6)
    
    @State private var spinCount = 0
    @State private var spinRequest = SlotMachine.SpinRequest(
        spinNumber: 0,
        win: false,
        spinTime: Config.Hook.baseSpinTime,
        spinImageAmount: Config.Hook.baseSpinImageAmount,
        spinVolume: Config.Hook.baseSpinVolume
    )
    
    func spinHistoryAppend(amount: Double) -> Void {
        for i in 0...2 {
            if spinHistoryAmounts[i] == nil {
                spinHistoryAmounts[i] = amount
                return
            }
        }
        
        for i in 0...1 {
            spinHistoryAmounts[i] = spinHistoryAmounts[i + 1]
        }
        
        spinHistoryAmounts[2] = amount
    }
    
    private func handleSpinResult(win: Bool, balance: Double? = nil) {
        var balanceChange: Double = (win ? Config.Hook.winAmount : Config.Hook.loseAmount)

        if balance != nil {
            demoBalance = balance!
        } else {
            demoBalance += balanceChange
        }
        
        spinHistoryAppend(amount: balanceChange)
        balanceHistory.append(demoBalance)
    }
    
    func spin(
        win: Bool,
        spinTime: Double,
        spinImageAmount: Int,
        spinVolume: Float,
        afterSpinAction: @escaping () -> Void
    ) -> Void {
        guard !spinning else { return }
        
        spinning = true
        spinCount += 1
        
        spinRequest = .init(
            spinNumber: spinCount,
            win: win,
            spinTime: spinTime,
            spinImageAmount: spinImageAmount,
            spinVolume: spinVolume
        )
        
        Task {
            try? await Task.sleep(for: .seconds(spinTime))
            
            handleSpinResult(win: win)
            afterSpinAction()
        }
    }
    
    func simulatedSpin() -> Void {
        if !spinning && spinCount < 3 {
            let afterSpinAction: () -> Void = {
                Task {
                    if spinCount == 3 {
                        // TODO: #5 Transition Here
                        
                        try? await Task.sleep(for: .seconds(0.8))
                        spinning = false
                        stage = 2
                    } else {
                        spinning = false
                    }
                }
            }
            
            spin(
                win: spinCount == winSpin,
                spinTime: Config.Hook.baseSpinTime,
                spinImageAmount: Config.Hook.baseSpinImageAmount,
                spinVolume: Config.Hook.baseSpinVolume,
                afterSpinAction: afterSpinAction
            )
        }
    }
    
    private func finishChart() async {
        for i in 9...5000 { // 4,000 exhaust limit
            if demoBalance < Config.Hook.betSize {
                handleSpinResult(win: false, balance: 0)
                return
            } else if demoBalance > Config.Hook.takeProfit - Config.Hook.winAmount {
                handleSpinResult(win: false)
                return
            }
            
            for _ in 0..<Int((Double(i) / 9.0).rounded()) {
                handleSpinResult(win: 0 == Int.random(in: 0...2))
            }
            
            try? await Task.sleep(for: .milliseconds(32))
        }
    }
    
    func autoSpin() -> Void {
        if !autoSpinning {
            autoSpinning = true
            spinCount += 1
            
            let autoSpinDelays: [Double] = [
                0,
                Config.Hook.autoSpinTimes[0] + Config.Hook.autoSpinWaitTime,
                Config.Hook.autoSpinTimes[0] + Config.Hook.autoSpinTimes[1] + Config.Hook.autoSpinWaitTime * 2
            ]
            
            let autoSpinTotalTime = Config.Hook.autoSpinTimes[0] + Config.Hook.autoSpinTimes[1] + Config.Hook.autoSpinTimes[2] + Config.Hook.autoSpinWaitTime * 2
            
            for i in 0...2 {
                Task {
                    try? await Task.sleep(for: .seconds(autoSpinDelays[i]))
                    
                    spin(
                        win: spinCount == winAutoSpin,
                        spinTime: Config.Hook.autoSpinTimes[i],
                        spinImageAmount: Config.Hook.autoSpinImageAmounts[i],
                        spinVolume: Config.Hook.autoSpinVolumes[i],
                        afterSpinAction: { spinning = false }
                    )
                }
            }
            
            Task {
                try? await Task.sleep(for: .seconds(Config.Hook.machineFadeDelay))
                
                withAnimation(.easeInOut(duration: Config.Hook.machineFadeDur)) {
                    mainTransitionProgress = 1
                }
            }
            
            Task {
                try? await Task.sleep(for: .seconds(autoSpinTotalTime))
                
                await finishChart()
            }
        }
    }
    
    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()

            if stage == 1 || stage == 2 {
                VStack {
                    HeaderLogo()

                    Spacer()

                    VStack {
                        Text("Welcome!")
                            .font(.custom("Gelasio", size: 64))
                            .foregroundStyle(.tint)

                        Text("Simulate a spin to see the\ncasino's math in action!")
                            .font(.system(size: 20))
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.text)
                    }

                    Spacer()

                    VStack(spacing: 24) {
                        BalanceDisplay(demoBalance: demoBalance, betSize: Config.Hook.betSize)

                        ZStack {
                            SlotMachine(spinRequest: $spinRequest)
                                .opacity(1 - mainTransitionProgress)

                            BalanceChart(balanceHistory: balanceHistory)
                                .frame(width: 344, height: 200)
                                .opacity(mainTransitionProgress)
                        }
                    }

                    Spacer()

                    SpinHistory(amounts: spinHistoryAmounts)

                    Spacer()

                    Button {
                        if stage == 1 {
                            simulatedSpin()
                        } else {
                            autoSpin()
                        }
                    } label: {
                        Text(stage == 1 ? "Simulate Spin" : "Auto Spin")
                            .animation(.easeInOut(duration: 0.4))
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(Color(spinning || autoSpinning ? .text : .white))
                            .animation(.easeInOut(duration: 0.4), value: spinning || autoSpinning)
                            .frame(width: 340, height: 54)
                            .glassEffect(
                                .regular.tint(
                                    spinning || autoSpinning ?
                                    .glassPassive :
                                    Color(hex: "11A711").opacity(0.6)).interactive(),
                                in: Capsule()
                            )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.vertical, 24)
            }

            if stage == 3 {
                VStack {
                    Text("Hook")
                        .foregroundStyle(.text)

                    ContinueButton(action: onContinue)
                }
            }
        }
    }
}

#Preview {
    HookView(onContinue: {})
}
