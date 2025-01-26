//
//  InstructionView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 10/11/2567 BE.
//

import SwiftUI
import AVFoundation

struct Step {
    var image: String
    var description: String
}

struct InstructionView: View {
    @State private var startCPR = false
    @State private var current: Int = 0
    @State private var synthesizer = AVSpeechSynthesizer() // Speech synthesizer instance

    var steps: [Step] = [
        Step(image: "cpr1", description: "Call for help from everyone"),
        Step(image: "cpr2", description: "Lay the person on their back."),
        Step(image: "cpr3", description: "Open the airway by tilting their head up."),
        Step(image: "cpr3", description: "Adjust your own position.")
    ]
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()

            TabView(selection: $current) {
                ForEach(0..<steps.count, id: \.self) { i in
                    VStack {
                        InstructionCardView(step: steps[i], order: i)
                            .padding(.bottom)

                        HStack {
                            Button {
                                current -= 1
                                speakStep(current) // Speak when navigating back
                            } label: {
                                Text("Back")
                                    .padding()
                                    .foregroundStyle(Color.colorContrast)
                                    .font(.title3)
                            }
                            .frame(width: 100, height: 60)
                            .background(Color.colorText2)
                            .cornerRadius(15)
                            .opacity(current == 0 ? 0.2 : 1)
                            .disabled(current == 0)

                            Button {
                                if current == 0 || current == 1 || current == 2{
                                    current += 1
                                    speakStep(current) // Speak when moving to next step
//                                } else if current == 2{
                                    // Placeholder for any future action
                                }
                            } label: {
                                if current == 3 {
                                    Button(action: { startCPR = true }) {
                                        Text("Start CPR")
                                            .padding()
                                            .foregroundStyle(Color.colorContrast)
                                            .background(Color.colorText2)
                                            .cornerRadius(15)
                                            .frame(width: 150, height: 60)
                                    }
                                    NavigationLink("", destination: CprView(), isActive: $startCPR)
                                } else {
                                    Text("Next")
                                        .padding()
                                        .foregroundStyle(Color.colorContrast)
                                        .font(.title3)
                                }
                            }
                            .frame(width: 100, height: 60)
                            .background(Color.colorText2)
                            .cornerRadius(15)
                        }
                    }
                }
            }
        }
        .onAppear {
            UIScrollView.appearance().isScrollEnabled = false
            speakStep(current) // Speak when the view appears
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
    
    // Function to speak the current step
    func speakStep(_ stepIndex: Int) {
        let stepDescription = steps[stepIndex].description
        let utterance = AVSpeechUtterance(string: stepDescription)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-GB")
        utterance.rate = 0.5 // Adjust speech rate if needed
        synthesizer.speak(utterance)
    }
}

struct InstructionCardView: View {
    var step: Step
    var order: Int
    
    var body: some View {
        VStack {
            Image(step.image)
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 400)
            
            Text("STEP \(order + 1)")
                .foregroundStyle(Color.colorText1)
                .font(.title)
                .bold()
            
            Text(step.description)
                .foregroundStyle(Color.colorText2)
                .font(.title2)
        }
    }
}

#Preview {
    InstructionView()
}
