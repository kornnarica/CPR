//
//  CprView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 10/11/2567 BE.
//

import SwiftUI
import AVFoundation

enum AnimationState: CaseIterable {
    case initial
    case expand
    
    var size: CGSize {
        switch self {
        case .initial:
            return CGSize(width: 1, height: 1)
        case .expand:
            return CGSize(width: 1.5, height: 1.5)
        }
    }
    
    var opacity: Double {
        switch self {
        case .initial:
            return 0.5
        case .expand:
            return 0.25
        }
    }
}

var audioPlayer: AVAudioPlayer?

struct CprView: View {
    @State private var AEDArrives = false
    @State private var minute = 2
    @State private var second = 0
    @State private var timerDisplay = ""
    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State private var blowTimer = Timer.publish(every: 15, on: .main, in: .common).autoconnect()
    @State private var beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
    @State private var showButton = false
    @State private var buttonTimer = 15
    @State private var isButtonActive = false
    @State private var beatCount = 0
    @State private var mouthBlowMode = false
    @State private var mouthBlowModeTimer = Timer.publish(every: 10, on: .main, in: .common)
    @State private var showAlert = false
    @State private var showChangePersonButton = false
    @State private var showMouthBlowButton = false
    
    var bystanders: Int
    
    let synthesizer = AVSpeechSynthesizer()
    
    let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                
                VStack {
                    Text(timerDisplay)
                        .font(.custom("renner", size: 60))
                        .bold()
                        .foregroundStyle(Color.colorText1)
                        .padding(.top, 30)
                        .onReceive(timer) { _ in
                            if second == 0 && minute != 0 {
                                minute -= 1
                                second = 59
                                
                            } else if second == 8 && minute == 0 {
                                let utterance = AVSpeechUtterance(string: "prepare to Change person or call for help")
                                utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                                utterance.rate = 0.5
                                
                                synthesizer.speak(utterance)
                                second -= 1
                                
                            }else if second == 1 && minute == 1{
                                let utterance = AVSpeechUtterance(string: "Don't stop doing CPR")
                                utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                                utterance.rate = 0.5
                                synthesizer.speak(utterance)
                                
                                second -= 1
                            } else if second == 0 && minute == 0 {
                                timer.upstream.connect().cancel()
                                audioPlayer?.stop()
                                
                                if bystanders == 1 {
                                    showAlert = true
                                } else {
                                    let utterance = AVSpeechUtterance(string: "Change person")
                                    utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                                    utterance.rate = 0.5
                                    
                                    synthesizer.speak(utterance)
                                }
                            } else {
                                second -= 1
                            }
                            if second / 10 == 0 {
                                timerDisplay = "0\(minute):0\(second)"
                            } else {
                                timerDisplay = "0\(minute):\(second)"
                            }
                        }
                        .onReceive(blowTimer) { _ in
                            if second <= 10 && minute == 0 {
                                blowTimer.upstream.connect().cancel()
                            } else {
                                withAnimation {
                                    self.showButton = true
                                    
                                    let utterance = AVSpeechUtterance(string: "Give 2 mouth blows")
                                    utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                                    utterance.rate = 0.5
                                    
                                    synthesizer.speak(utterance)
                                }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                                    withAnimation {
                                        self.showButton = false
                                    }
                                }
                            }
                        }
                        .onReceive(beatTimer) { _ in
                            if second == 0 && minute == 0 {
                                beatTimer.upstream.connect().cancel()
                            } else {
                                beatCount += 1
                            }
                        }
                
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
            }
                .frame(height: 100)
                
                Spacer()
                
                if mouthBlowMode == false {
                    ZStack(alignment: .center) {
                        ForEach(1..<5) { i in
                            Circle()
                                .frame(width: CGFloat(250 - (i * 30)), height: CGFloat(250 - (i * 30)))
                                .foregroundStyle(Color.color2)
                                .phaseAnimator(AnimationState.allCases) { content, state in
                                    content
                                        .scaleEffect(state.size)
                                        .opacity(state.opacity)
                                } animation: { state in
                                    return .easeInOut.speed(0.8)
                                }
                        }
                        
                        Text("\(beatCount)")
                            .font(.system(size: 90))
                            .foregroundStyle(Color.colorBackground)
                            .bold()
                    }
                    .frame(height: 100)
                    .transition(.push(from: .trailing))
                    
                } else {
                    
                    Image("cprMouthBlow")
                        .resizable()
                        .frame(width: 300, height: 300)
                        .transition(.push(from: .trailing))
                        .onReceive(mouthBlowModeTimer) { _ in
                            withAnimation {
                                mouthBlowMode = false
                            }
                            mouthBlowModeTimer.connect().cancel()
                            timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                            audioPlayer?.play()
                            beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
                            blowTimer = Timer.publish(every: 15, on: .main, in: .common).autoconnect()
                        }
                    
                    Text("Give 2 mouth blows within 10 seconds")
                        .font(.custom("renner", size: 30))
                        .multilineTextAlignment(.center)
                }
                
                Spacer()
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                
                // "2 Mouth Blows (Optional)" Button
                if showButton {
                    Button("2 Mouth Blows (Optional)") {
                        withAnimation {
                            mouthBlowMode = true
                        }
                        
                        mouthBlowModeTimer = Timer.publish(every: 10, on: .main, in: .common)
                        mouthBlowModeTimer.connect()
                        
                        beatCount = 0
                        timer.upstream.connect().cancel()
                        beatTimer.upstream.connect().cancel()
                        blowTimer.upstream.connect().cancel()
                        audioPlayer?.stop()
                        
                        withAnimation {
                            showButton = false
                        }
                    }
                    .foregroundStyle(Color.colorBackground)
                    .font(.custom("renner", size: 30))
                    .bold()
                    .padding()
                    .frame(width: 300) // Fixed width for consistent ratio
                    .background(Color.color3)
                    .cornerRadius(300 * cornerRadiusRatio)
                    .opacity(showMouthBlowButton ? 1 : 0)
                    .scaleEffect(showMouthBlowButton ? 1 : 0.8)
                    .offset(y: showMouthBlowButton ? 0 : 20)
                    .animation(.easeOut(duration: 0.5), value: showMouthBlowButton)
                    .onAppear {
                        showMouthBlowButton = true
                    }
                }
                
                // "Change Person" Button (shown when minute and second are 0 and there is more than 1 bystander)
                if minute == 0 && second == 0 && bystanders > 1 {
                    Button("Change Person") {
                        minute = 2
                        second = 0
                        timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                        audioPlayer?.play()
                        beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
                        blowTimer = Timer.publish(every: 15, on: .main, in: .common).autoconnect()
                        beatCount = 0
                    }
                    .font(.custom("renner", size: 30))
                    .foregroundStyle(Color.colorBackground)
                    .frame(width: 300, height: 75)
                    .background(Color.color3)
                    .cornerRadius(300 * cornerRadiusRatio)
                    .opacity(showChangePersonButton ? 1 : 0)
                    .scaleEffect(showChangePersonButton ? 1 : 0.8)
                    .onAppear {
                        withAnimation(.easeOut(duration: 0.5)) {
                            showChangePersonButton = true
                        }
                    }
                }
                
                Button {
                    AEDArrives = true
                } label: {
                    Text("AED arrives")
                        .foregroundStyle(Color.colorText1)
                        .font(.title)
                        .bold()
                        .padding(.bottom, 100)
                }
                NavigationLink("", destination: AEDArrivesView(), isActive: $AEDArrives)
            }
        }
        .alert("CALL FOR HELP", isPresented: $showAlert, actions: {
            Button("OK") {
                minute = 2
                second = 0
                timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                audioPlayer?.play()
                beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
                blowTimer = Timer.publish(every: 15, on: .main, in: .common).autoconnect()
                beatCount = 0
            }
        })
        .onAppear {
            timerDisplay = "0\(minute):0\(second)"
            playSound(sound: "metronome", type: "wav")
            timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
            audioPlayer?.play()
            beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
            blowTimer = Timer.publish(every: 15, on: .main, in: .common).autoconnect()
            
            let utterance = AVSpeechUtterance(string: "Start doing CPR")
            utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
            utterance.rate = 0.5
            
            synthesizer.speak(utterance)
        }
        .onDisappear {
            minute = 2
            second = 0
            beatCount = 0
            timer.upstream.connect().cancel()
            beatTimer.upstream.connect().cancel()
            blowTimer.upstream.connect().cancel()
            audioPlayer?.stop()
        }
    }
    
    func playSound(sound: String, type: String) {
        if let path = Bundle.main.path(forResource: sound, ofType: type) {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                audioPlayer?.numberOfLoops = -1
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
    CprView(bystanders: 2)
}
