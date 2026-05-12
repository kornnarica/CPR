//
//  CallAmbulanceView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 11/2/2568 BE.
//

import SwiftUI
import AVFoundation


struct CallAmbulanceView: View {
    var selectGender: String
    var selectAge: String
    var selectPatients: String
    var selectCondition: String
    var selectBystanders: String
    
    let synthesizer = AVSpeechSynthesizer()
    
    var body: some View {
        ZStack{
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
                    .padding(.bottom, 10)
                
                Text("Call Ambulance")
                    .font(.custom("Renner", size:40))
                    .foregroundColor(Color.colorBackground)
                    .fontWeight(.bold)
                    .frame(width: 325, height: 100)
                    .background(Color.color2)
                    .cornerRadius(30)
                
                Text("Real Case Scenario")
                    .foregroundColor(Color.colorText1)
                    .font(.custom("renner", size: 25))
                    .padding(.top,20)
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .padding(10)
                
                VStack{
                    Text("The button will automatically dial an ambulance ")
                        .font(.custom("Renner", size: 20))
                        .foregroundColor(Color.colorText1) +
                    Text("(911/1669)")
                        .font(.custom("Renner", size: 20))
                        .foregroundColor(Color.color1) +
                    Text(" for help, and a voice will play during the call to minimize the need for manual communication \n\n You could try by pressing the button here")
                        .font(.custom("Renner", size: 20))
                        .foregroundColor(Color.colorText1)
                }
                .frame(width: 300, height: 200)
                .multilineTextAlignment(.center)

                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .padding(10)
                
                Button {
                    let selections = [
                        "Gender: \(selectGender.isEmpty ? "Not selected" : selectGender)",
                        "Age: \(selectAge.isEmpty ? "Not selected" : selectAge)",
                        "Patients: \(selectPatients.isEmpty ? "Not selected" : selectPatients)",
                        "Condition: \(selectCondition.isEmpty ? "Not selected" : selectCondition)",
                        "Bystanders: \(selectBystanders.isEmpty ? "Not selected" : selectBystanders)"
                    ]
                    
                    let sentence = selections.joined(separator: ". ")
                    
                    let utterance = AVSpeechUtterance(string: "Hello, there's an emergency that requires help. Someone is unconscious, that person is \(sentence)")
                    utterance.voice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.compact.en-US.Samantha")
                    utterance.rate = 0.4
                    
                    synthesizer.speak(utterance)
                } label: {
                    Text("Try Calling Ambulance")
                        .bold()
                        .padding()
                        .frame(width: 250, height: 50)
                        .background(Color.color1)
                        .foregroundColor(Color.colorBackground)
                        .cornerRadius(10)
                }
            }
        }
    }
}

#Preview {
    CallAmbulanceView(
        selectGender: "Male",
        selectAge: "Adult",
        selectPatients: "1",
        selectCondition: "Not Breathing",
        selectBystanders: "Alone"
    )
}
