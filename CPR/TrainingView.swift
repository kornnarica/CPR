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
                            .frame(width: 350, height: 400)
                        
                        Rectangle()
                            .frame(width: 300, height: 1)
                            .foregroundStyle(Color.color2)
                    }
                    HStack {
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            Text(viewModel.predictedResult ?? "No Result")
                                .font(.custom("Renner", size: 20))
                                .bold()
                                .foregroundStyle(Color.colorBackground)
                        }
                        .padding(5)
                        
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            Text("\(viewModel.cprBPM)")
                                .font(.custom("Renner", size: 20))
                                .bold()
                                .foregroundStyle(Color.colorBackground)
                        }
                        .padding(5)
                        
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            Text("\(viewModel.count)")
                                .font(.custom("Renner", size: 20))
                                .bold()
                                .foregroundStyle(Color.colorBackground)
                        }
                        .padding(5)
                    }
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                    
                    Text("Feedback")
                        .font(.custom("Renner",size: 30))
                        .foregroundStyle(Color.colorBackground)
                    
                    ZStack{
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .cornerRadius(50)
                            .foregroundStyle(Color.color3)
                        HStack{
                            Text(viewModel.cprSpeedFeedback)
                                .foregroundColor(Color.colorBackground)
                                .fontWeight(.bold)
                                .frame(width: 300, height: 100)
                                .background(Color.color3)
                                .cornerRadius(50)
                        }
                    }
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                }
            }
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
        
        let utterance = AVSpeechUtterance(string: message)
        utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }
}

struct TrainingView_Previews: PreviewProvider {
    static var previews: some View {
        TrainingView()
    }
}
