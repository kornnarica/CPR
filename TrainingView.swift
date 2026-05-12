//
//  TrainingView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 15/12/2567 BE.
//

import SwiftUI
import UIKit
import CoreMotion
import AVFoundation

@available(iOS 17.0, *)
struct TrainingView: View {
    
    @StateObject var viewModel = ViewModel()
    @State private var synthesizer = AVSpeechSynthesizer()
    @State private var goToTrainingInstruction = false
    @State var isMac: Bool? = nil
    @State private var cprCount = 10
    private let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.colorBackground
                    .ignoresSafeArea()
                VStack {
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                    
                    if isMac == true{
                        if let currentFrame = viewModel.currentFrame {
                            Image(decorative: currentFrame, scale: 1)
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .clipped()
                        }
                    }else if isMac == false{
                        if let currentFrame = viewModel.currentFrame {
                            Image(decorative: currentFrame, scale: 1, orientation: .left)
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .clipped()
                        }
                    }
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                    
                    
                    HStack {
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            
                            VStack {
                                let formattedResult = formatPredictedResult(viewModel.predictedResult)
                                Text(formattedResult.0)
                                    .font(.custom("Renner", size: 20))
                                    .bold()
                                    .foregroundStyle(Color.colorBackground)
                                if let bracketText = formattedResult.1 {
                                    Text(bracketText)
                                        .font(.custom("Renner", size: 16))
                                        .foregroundStyle(Color.colorBackground)
                                }
                            }
                        }
                        .padding(5)
                        
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            VStack {
                                Text("\(viewModel.cprBPM)")
                                    .font(.custom("Renner", size: 20))
                                    .bold()
                                    .foregroundStyle(Color.colorBackground)
                                Text("BPM")
                                    .font(.custom("Renner", size: 20))
                                    .bold()
                                    .foregroundStyle(Color.colorBackground)
                            }
                        }
                        .padding(5)
                        
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            VStack {
                                Text("\(viewModel.count)")
                                    .font(.custom("Renner", size: 20))
                                    .bold()
                                    .foregroundStyle(Color.colorBackground)
                                Text("Times")
                                    .font(.custom("Renner", size: 20))
                                    .bold()
                                    .foregroundStyle(Color.colorBackground)
                            }
                        }
                        .padding(5)
                    }
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                    
                    Text(viewModel.cprSpeedFeedback)
                        .foregroundColor(Color.colorBackground)
                        .fontWeight(.bold)
                        .frame(width: 300, height: 70)
                        .background(getColor(for: viewModel.cprSpeedFeedback))
                        .cornerRadius(300 * cornerRadiusRatio)
                        .padding(5)
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                    
                    Button(action: { goToTrainingInstruction = true }) {
                        Text("How to do CPR?")
                            .font(.custom("Renner", size: 23))
                            .foregroundColor(Color.colorBackground)
                            .fontWeight(.bold)
                            .frame(width: 300, height: 80)
                            .background(Color.color3)
                            .cornerRadius(300 * cornerRadiusRatio)
                    }
                    NavigationLink("", destination: TrainingInstructionsView(), isActive: $goToTrainingInstruction)
                }
            }
        }
        
        .onChange(of: viewModel.count) { oldValue, newValue in
            if viewModel.count == cprCount {
                cprCount += 10
                provideFeedback(bpm: Int(viewModel.cprBPM) ?? 0)
            }
        }

        .onAppear {
#if os(iOS)
#if targetEnvironment(macCatalyst)
            isMac = true
#else
            isMac = false
#endif
#endif
        }
    }
    
    
    
    func getColor(for feedback: String) -> Color {
        switch feedback {
        case "Good pace. Keep going.":
            return Color.green
        case "Too slow. Speed up.", "Too fast. Slow down.":
            return Color.color1
        default:
            return Color.color1
        }
    }
    
    func provideFeedback(bpm: Int) {
        var message = ""
        if bpm < 100 {
            message = "Too slow. Speed up."
        } else if bpm > 120 {
            message = "Too fast. Slow down."
        } else {
            message = "Good pace. Keep going."
        }
        
        viewModel.cprSpeedFeedback = message
        
        let utterance = AVSpeechUtterance(string: message)
        utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }
    
    func formatPredictedResult(_ result: String?) -> (String, String?) {
        guard let result = result else { return ("No Result", nil) }
        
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
