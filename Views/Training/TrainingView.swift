//
//  TrainingView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 15/12/2567 BE.
//

import SwiftUI
import AVFoundation

@available(iOS 17.0, *)
struct TrainingView: View {
    @StateObject var viewModel = ViewModel()
    @State private var synthesizer = AVSpeechSynthesizer()
    @State private var goToTrainingInstruction = false
    @State private var cprCount = 10
    @State private var pulseScale: CGFloat = 1.0
    
    private let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.colorBackground.ignoresSafeArea()
                
                VStack(spacing: 25) {
                    VStack {
                        if let currentFrame = viewModel.currentFrame {
                            Image(decorative: currentFrame, scale: 1, orientation: .left)
                                .resizable()
                                .scaledToFill()
                                .frame(height: geometry.size.height * 0.45)
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 30)
                                        .stroke(Color.color2.opacity(0.2), lineWidth: 3)
                                )
                                .shadow(color: .black.opacity(0.15), radius: 15, x: 0, y: 8)
                        } else {
                            ZStack {
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color.color2.opacity(0.05))
                                VStack(spacing: 12) {
                                    ProgressView()
                                        .tint(Color.color1)
                                    Text("Aligning AI Camera...")
                                        .font(.custom("Renner", size: 16))
                                        .foregroundColor(.secondary)
                                }
                            }
                            .frame(height: geometry.size.height * 0.45)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)

                    HStack(spacing: 12) {
                        StatCard(title: "POSTURE",
                                 value: formatPredictedResult(viewModel.predictedResult).0,
                                 subValue: formatPredictedResult(viewModel.predictedResult).1,
                                 color: Color.color3)

                        ZStack {
                            Circle()
                                .stroke(lineWidth: 4)
                                .scaleEffect(pulseScale)
                                .opacity(2 - Double(pulseScale))
                                .foregroundStyle(Color.green.opacity(0.6))
                            
                            BPMRingView(bpm: Int(viewModel.cprBPM) ?? 0)
                                .frame(width: 80, height: 80)
                        }
                        .onReceive(viewModel.$count) { _ in
                            withAnimation(.easeOut(duration: 0.3)) {
                                pulseScale = 1.6
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                pulseScale = 1.0
                            }
                        }

                        StatCard(title: "TOTAL",
                                 value: "\(viewModel.count)",
                                 subValue: "Times",
                                 color: Color.color3)
                    }
                    .padding(.horizontal)

                    VStack {
                        Text(viewModel.cprSpeedFeedback)
                            .font(.custom("Renner", size: 24))
                            .foregroundColor(.white)
                            .fontWeight(.black)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .frame(height: 90)
                            .background(getColor(for: viewModel.cprSpeedFeedback))
                            .clipShape(RoundedRectangle(cornerRadius: 22))
                            .shadow(color: getColor(for: viewModel.cprSpeedFeedback).opacity(0.3), radius: 10, y: 5)
                    }
                    .padding(.horizontal)


                    Button(action: { goToTrainingInstruction = true }) {
                        Label("Instructions", systemImage: "info.circle.fill")
                            .font(.custom("Renner", size: 20))
                            .foregroundColor(Color.colorBackground)
                            .bold()
                            .frame(maxWidth: .infinity)
                            .frame(height: 64)
                            .background(Color.color1)
                            .clipShape(Capsule())
                            .shadow(radius: 4, y: 2)
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 20)
                }
            }
        }
        .background {
            NavigationLink("", destination: TrainingInstructionsView(), isActive: $goToTrainingInstruction)
                .hidden()
        }
        .onChange(of: viewModel.count) { _, _ in
            if viewModel.count == cprCount {
                cprCount += 10
                provideFeedback(bpm: Int(viewModel.cprBPM) ?? 0)
            }
        }
    }
    
    func getColor(for feedback: String) -> Color {
        switch feedback {
        case "Good pace. Keep going.", "CPR speed is correct!": return .green
        case "Too slow. Speed up.", "Too fast. Slow down.": return Color.color1
        default: return Color.color2
        }
    }

    func provideFeedback(bpm: Int) {
        var message = ""
        if bpm < 100 {
            message = "Too slow. Speed up."
            HapticManager.shared.playNotification(type: .warning)
        } else if bpm > 120 {
            message = "Too fast. Slow down."
            HapticManager.shared.playNotification(type: .warning)
        } else {
            message = "Good pace. Keep going."
        }
        
        viewModel.cprSpeedFeedback = message
        
        let utterance = AVSpeechUtterance(string: message)
        utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }

    private func formatPredictedResult(_ result: String?) -> (String, String?) {
        guard let result = result else { return ("Waiting", nil) }
        if let range = result.range(of: "(") {
            let mainText = String(result[..<range.lowerBound]).trimmingCharacters(in: .whitespaces)
            let bracketText = String(result[range.lowerBound...]).trimmingCharacters(in: .whitespaces)
            return (mainText, bracketText)
        }
        return (result, nil)
    }
}

@available(iOS 17.0, *)
struct TrainingView_Previews: PreviewProvider {
    static var previews: some View {
        TrainingView()
    }
}
