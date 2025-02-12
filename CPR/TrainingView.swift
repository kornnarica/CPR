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

struct TrainingView: View {
    
    @StateObject var viewModel = ViewModel()
    @State private var synthesizer = AVSpeechSynthesizer()
    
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
                    
                    if let currentFrame = viewModel.currentFrame {
                        Image(decorative: currentFrame, scale: 1, orientation: Image.Orientation.left)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 400, height: 400)
                        
                        Rectangle()
                            .frame(width: 300, height: 1)
                            .foregroundStyle(Color.color2)
                    }
                    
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
                        .frame(width: 300, height: 100)
                        .background(getColor(for: viewModel.cprSpeedFeedback))
                        .cornerRadius(50)
                        .padding(5)
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                }
            }
        }
    }
    
    func getColor(for feedback: String) -> Color {
        switch feedback {
        case "Good pace. Keep going.":
            return Color.green
        case "Too slow. Speed up.", "Too fast. Slow down.":
            return Color.color1
        default:
            return Color.color3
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

struct TrainingView_Previews: PreviewProvider {
    static var previews: some View {
        TrainingView()
    }
}
