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
    let synthesizer = AVSpeechSynthesizer()
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                VStack {
                    Text(timerDisplay)
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color.colorText1)
                        .onReceive(timer) { _ in
                            if second == 0 && minute != 0 {
                                minute -= 1
                                second = 59
                            }else if second == 8 && minute == 0{
                                let utterance = AVSpeechUtterance(string: "prepare to Change person")
                                utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                                utterance.rate = 0.5
                                
                                synthesizer.speak(utterance)
                                second -= 1
                                
                            } else if second == 0 && minute == 0 {
                                let utterance = AVSpeechUtterance(string: "Change person")
                                utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                                utterance.rate = 0.5
                                
                                synthesizer.speak(utterance)
                                
                                timer.upstream.connect().cancel()
                                audioPlayer?.stop()
                                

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
                            if second <= 10 && minute == 0{
                                blowTimer.upstream.connect().cancel()
                            }else{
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
                            if second == 0 && minute == 0{
                                beatTimer.upstream.connect().cancel()
                            }else{
                                beatCount += 1
                            }
                        }
                    
                    if minute == 0 && second == 0 {
                        Button("Change Person") {
                            minute = 2
                            second = 0
                            timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                            audioPlayer?.play()
                            beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
                            blowTimer = Timer.publish(every: 15, on: .main, in: .common).autoconnect()
                            beatCount = 0
                        }
                    }
                }
                .frame(height: 100)
                
                Spacer()
                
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
                        .font(.system(size: 80))
                        .foregroundStyle(Color.colorContrast)
                        .bold()
                }
                .frame(height: 100)
                
                Spacer()
                
                if showButton {
                    Button("2 Mouth Blows (Optional)") {

                        beatTimer.upstream.connect().cancel()
                        audioPlayer?.stop()
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
                            beatTimer = Timer.publish(every: 60/120, on: .main, in: .common).autoconnect()
                            playSound(sound: "metronome", type: "wav")
                        }

                        // Increase time for the CPR timer
                        second += 10
                        if second >= 60 {
                            second -= 60
                            minute += 1
                        }
                        
                        withAnimation {
                            self.showButton = false
                        }
                    }
                    .foregroundStyle(Color.colorText1)
                    .font(.title)
                    .bold()
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
                    .transition(.scale)

                    .foregroundStyle(Color.colorText1)
                    .font(.title)
                    .bold()
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
                    .transition(.scale)
                }
                
                HStack {
                    Button {
                        // Implement ambulance call functionality here
                    } label: {
                        Text("Call ambulance")
                            .foregroundStyle(Color.colorText1)
                            .font(.title)
                            .bold()
                    }
                }
            }
        }
        .onAppear {
            timerDisplay = "0\(minute):\(second)"
            playSound(sound: "metronome", type: "wav")
        }
        .onDisappear {
            audioPlayer?.stop()
            blowTimer.upstream.connect().cancel()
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
    CprView()
}
