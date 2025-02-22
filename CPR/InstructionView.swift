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

struct InstructionCardView: View {
    var step: Step
    var order: Int
    
    var body: some View {
        VStack {
            Text("Instructions")
                .font(.custom("Renner", size: 55))
                .bold()
            
            Rectangle()
                .frame(width: 300, height: 1)
                .foregroundStyle(Color.color2)
            
            Rectangle()
                .frame(width: 300, height: 1)
                .foregroundStyle(Color.color2)
                .padding(10)
            
            Image(step.image)
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 350)
            
            Text("Step \(order + 1)")
                .foregroundStyle(Color.colorText1)
                .font(.custom("Renner", size: 30))
                .bold()
                .padding(10)
            
            Text(step.description)
                .foregroundStyle(Color.colorText2)
                .font(.custom("Renner", size: 20))
        }
    }
}

struct InstructionView: View {
    @State private var startCPR = false
    @State private var current: Int = 0
    @State private var synthesizer = AVSpeechSynthesizer()
    @State private var startTimer = Timer.publish(every: 0.5, on: .main, in: .common)
    @State private var prepareCPR = false
    @State private var countdown = 3
    var bystanders: Int
    
    var steps: [Step] = [
        Step(image: "cpr1", description: "Call for help from everyone"),
        Step(image: "cpr2", description: "Lay the person on their back."),
        Step(image: "cpr3", description: "Open the airway by tilting their head up."),
        Step(image: "cpr4", description: "Adjust your position according to the picture.")
    ]
    
    // Define the corner radius ratio (based on a width of 300 and a corner radius of 20)
    private let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            if prepareCPR == false {
                TabView(selection: $current) {
                    ForEach(0..<steps.count, id: \.self) { i in
                        VStack {
                            InstructionCardView(step: steps[i], order: i)
                                .padding(.bottom)
                            
                            HStack {
                                // Back Button
                                Button {
                                    current -= 1
                                    speakStep(current) // Speak when navigating back
                                } label: {
                                    Text("Back")
                                        .padding()
                                        .foregroundStyle(Color.colorContrast)
                                        .font(.title3)
                                }
                                .frame(width: 100, height: 50)
                                .background(Color.colorText2)
                                .cornerRadius(100 * cornerRadiusRatio)  // 100 * (20/300) ≈ 6.67
                                .opacity(current == 0 ? 0.2 : 1)
                                .disabled(current == 0)
                                
                                // Next Button (or Start CPR when on the last step)
                                Button {
                                    if current == 0 || current == 1 || current == 2 {
                                        current += 1
                                        speakStep(current)
                                    }
                                } label: {
                                    if current == 3 {
                                        // Nested Start CPR Button when on the last step
                                        Button(action: {
                                            startTimer = Timer.publish(every: 0.5, on: .main, in: .common)
                                            startTimer.connect()
                                            prepareCPR = true
                                        }) {
                                            Text("Start CPR")
                                                .padding()
                                                .foregroundStyle(Color.colorContrast)
                                                .background(Color.colorText2)
                                                .cornerRadius(120 * cornerRadiusRatio)  // 120 * (20/300) ≈ 8
                                                .frame(width: 120, height: 50)
                                                .fixedSize(horizontal: true, vertical: false)
                                        }
                                    } else {
                                        Text("Next")
                                            .padding()
                                            .foregroundStyle(Color.colorContrast)
                                            .font(.title3)
                                    }
                                }
                                .frame(width: 100, height: 50)
                                .background(Color.colorText2)
                                .cornerRadius(100 * cornerRadiusRatio)  // 100 * (20/300) ≈ 6.67
                            }
                        }
                    }
                }
            } else {
                // Countdown and transition to CPR View
                Text("\(countdown)")
                    .onReceive(startTimer) { _ in
                        if countdown > 0 {
                            playSound(sound: "metronome", type: "wav")
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                countdown -= 1
                            }
                        } else if countdown == 0 {
                            startCPR = true
                            startTimer.connect().cancel()
                        }
                    }
                    .font(.custom("renner", size: 200))
                    .fontWeight(.bold)
                    .foregroundColor(Color.colorBackground)
                    .padding()
                    .background(
                        Circle()
                            .scaledToFit()
                            .frame(width: 300, height: 300)
                            .foregroundStyle(Color.color1)
                    )
                
                NavigationLink("", destination: CprView(bystanders: bystanders), isActive: $startCPR)
            }
        }
        .onAppear {
            UIScrollView.appearance().isScrollEnabled = false
            speakStep(current)
            countdown = 3
            prepareCPR = false
            startCPR = false
            current = 0
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
    
    // Function to speak the current step
    func speakStep(_ stepIndex: Int) {
        let stepDescription = steps[stepIndex].description
        let utterance = AVSpeechUtterance(string: stepDescription)
        utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }
    
    func playSound(sound: String, type: String) {
        if let path = Bundle.main.path(forResource: sound, ofType: type) {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                audioPlayer?.numberOfLoops = 3
                audioPlayer?.enableRate = true
                audioPlayer?.rate = 1.2
                audioPlayer?.play()
            } catch {
                print("ERROR")
            }
        }
    }
}

#Preview {
    InstructionView(bystanders: 1)
}
