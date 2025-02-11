//
//  ContentView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 27/10/2567 BE.
//

import SwiftUI
import AVFoundation

struct selectButton: View {
    var label: String
    var isSelected: Bool
    var fontSize: CGFloat
    var buttonSize: CGFloat
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: isSelected ? "circle.fill" : "circle")
                    .resizable()
                    .frame(width: buttonSize, height: buttonSize)
                    .foregroundStyle(Color.color1)
                Text(label)
                    .font(.system(size: fontSize))
                    .padding(.trailing, 10)
                    .foregroundStyle(Color.colorText1)
                    .fixedSize(horizontal: true, vertical: true)
                    .frame(maxWidth: 80, alignment: .leading)
            }
            .padding(.leading, 20)
        }
    }
}

struct ContentView: View {
    @State private var goToInstruction = false
    @State private var callAmbulance = false
    @State var findAED = false
    @State var showAED: Bool = false
    let synthesizer = AVSpeechSynthesizer()
    
    @State private var selectGender: String = ""
    @State private var selectAge: String = ""
    @State private var selectPatients: String = ""
    @State private var selectCondition: String = ""
    @State private var selectBystanders: String = ""
    
    let gender = ["Male", "Female"]
    let age = ["Adult", "Child"]
    let patient = ["1", "2", "3+"]
    let condition = ["Breathing", "Gasping", "Not Breathing"]
    let bystanders = ["Alone", "2-5", "6+"]
    
    // Define the corner radius ratio based on the "Call Ambulance" button:
    // width = 300, cornerRadius = 20, so the ratio is 20/300.
    let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                // "Find Assistance" Button:
                // Width: 175 -> corner radius = 175 * cornerRadiusRatio ≈ 11.67
                Button {
                    showAED = true
                } label: {
                    Text("Find Assistance")
                        .font(.title3)
                        .bold()
                        .frame(width: 175, height: 75)
                        .background(Color.color3)
                        .cornerRadius(175 * cornerRadiusRatio)
                        .foregroundStyle(Color.colorBackground)
                        .padding(.top, 100)
                        .padding(.bottom, 5)
                }
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .padding(10)
                
                Text("What's Happening?")
                    .font(.system(size: 30))
                    .foregroundStyle(Color.colorText1)
                    .bold()
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .padding(10)
                
                VStack(spacing: 20) {
                    
                    // Gender Section
                    HStack(alignment: .center, spacing: 10) {
                        Text("Gender:")
                            .font(.system(size: 25))
                            .bold()
                            .frame(width: 120, alignment: .leading)
                            .padding(.leading, 20)
                        ForEach(gender, id: \.self) { gender in
                            selectButton(label: gender,
                                         isSelected: selectGender == gender,
                                         fontSize: 16,
                                         buttonSize: 20) {
                                selectGender = gender
                            }
                        }
                    }
                    
                    // Age Section
                    HStack(alignment: .center, spacing: 10) {
                        Text("Age:")
                            .font(.system(size: 25))
                            .bold()
                            .frame(width: 120, alignment: .leading)
                            .padding(.leading, 20)
                        ForEach(age, id: \.self) { age in
                            selectButton(label: age,
                                         isSelected: selectAge == age,
                                         fontSize: 16,
                                         buttonSize: 20) {
                                selectAge = age
                            }
                        }
                    }
                    
                    // Patients Section (Two-line layout)
                    HStack(alignment: .top, spacing: 10) {
                        Text("Patients:")
                            .font(.system(size: 25))
                            .bold()
                            .frame(width: 120, alignment: .leading)
                            .padding(.leading, 20)
                        
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                selectButton(label: "1",
                                             isSelected: selectPatients == "1",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectPatients = "1"
                                }
                                selectButton(label: "2",
                                             isSelected: selectPatients == "2",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectPatients = "2"
                                }
                            }
                            .padding(.bottom, 5)
                            
                            HStack {
                                selectButton(label: "3+",
                                             isSelected: selectPatients == "3+",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectPatients = "3+"
                                }
                            }
                        }
                    }
                    
                    // Condition Section (Two-line layout)
                    HStack(alignment: .top, spacing: 10) {
                        Text("Condition:")
                            .font(.system(size: 25))
                            .bold()
                            .frame(width: 120, alignment: .leading)
                            .padding(.leading, 20)
                        
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                selectButton(label: "Normal",
                                             isSelected: selectCondition == "Normal",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectCondition = "Normal"
                                }
                                
                                selectButton(label: "Gasping",
                                             isSelected: selectCondition == "Gasping",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectCondition = "Gasping"
                                }
                            }
                            .padding(.bottom, 5)
                            
                            HStack {
                                selectButton(label: "Not Breathing",
                                             isSelected: selectCondition == "Not Breathing",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectCondition = "Not Breathing"
                                }
                            }
                        }
                    }
                    
                    // Bystander Section (Two-line layout)
                    HStack(alignment: .top, spacing: 10) {
                        Text("Bystander:")
                            .font(.system(size: 25))
                            .bold()
                            .fixedSize(horizontal: true, vertical: false)
                            .frame(width: 120, alignment: .leading)
                            .padding(.leading, 20)
                        
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                selectButton(label: "Alone",
                                             isSelected: selectBystanders == "Alone",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectBystanders = "Alone"
                                }
                                
                                selectButton(label: "2-5",
                                             isSelected: selectBystanders == "2-5",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectBystanders = "2-5"
                                }
                            }
                            .padding(.bottom, 5)
                            
                            HStack {
                                selectButton(label: "6+",
                                             isSelected: selectBystanders == "6+",
                                             fontSize: 16,
                                             buttonSize: 20) {
                                    selectBystanders = "6+"
                                }
                            }
                        }
                    }
                    
                    // "Call Ambulance" Button:
                    // Width: 300 -> corner radius = 300 * cornerRadiusRatio = 20
                    Button(action: { callAmbulance = true }) {
                        Text("Call Ambulance")
                            .font(.custom("renner", size: 25))
                            .bold()
                            .frame(width: 300, height: 75)
                            .background(Color.colorText1)
                            .cornerRadius(300 * cornerRadiusRatio)
                            .foregroundStyle(Color.colorBackground)
                    }
                    NavigationLink("", destination: CallAmbulanceView(selectGender: "", selectAge: "", selectPatients: "", selectCondition: "", selectBystanders: ""), isActive: $callAmbulance)
                        .padding(10)
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                    
                    // "Continue" Button:
                    // Width: 300 -> corner radius = 300 * cornerRadiusRatio = 20
                    Button(action: { goToInstruction = true }) {
                        Text("Continue")
                            .bold()
                            .foregroundStyle(Color.colorBackground)
                            .fontWeight(.bold)
                            .font(.custom("renner", size: 30))
                            .frame(width: 300, height: 100)
                            .background(Color.color1)
                            .cornerRadius(300 * cornerRadiusRatio)
                    }
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                        .padding(.bottom, 20)
                }
                
                NavigationLink("", destination: InstructionView(bystanders: getByStanders()), isActive: $goToInstruction)
                    .padding(10)
            }
            if showAED {
                findAEDView(showAED: $showAED)
                    .transition(.move(edge: .bottom))
            }
        }
    }
    
    func getByStanders() -> Int {
        if selectBystanders == "Alone" {
            return 1
        } else {
            return 2
        }
    }
}

#Preview {
    ContentView()
}
