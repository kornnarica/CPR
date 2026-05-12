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
//                Image(systemName: isSelected ? "circle.fill" : "circle")
//                    .resizable()
//                    .frame(width: buttonSize, height: buttonSize)
//                    .foregroundStyle(Color.color1)
                Text(label)
                    .font(.custom("renner", size: 20))
                    .padding(.trailing, 10)
                    .foregroundStyle(Color.colorBackground)
                    .frame(width: 160, height: 40, alignment: .center)
                    .background(isSelected ? Color.color2 : Color.color2.opacity(0.5))
                    .cornerRadius(8)
            }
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
    let bystanders = ["Alone", "2-3", "4+"]
    
    let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            ScrollView {
                HStack {
                    Spacer()
                    VStack {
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
                        
                        
                        HStack(spacing: 10){
                            VStack(alignment: .leading, spacing: 5){
                                Text("Find Assistance")
                                    .font(.custom("renner", size: 24))
                                    .bold()
                                Text("Find AED and CPR helper")
                                    .font(.custom("renner", size: 18))
                            }
                            
                            Spacer()
                            
                            Button {
                                showAED = true
                            } label: {
                                Text("Search")
                                    .font(.custom("renner", size: 20))
                                    .bold()
                                    .frame(width: 90, height: 50)
                                    .background(Color.color1)
                                    .cornerRadius(175 * cornerRadiusRatio)
                                    .foregroundStyle(Color.colorBackground)
                            }
                        }
                        .frame(width: 370)
                        .padding([.top, .bottom], 12)
                        
                        Rectangle()
                            .frame(width: 300, height: 1)
                            .foregroundStyle(Color.color2)
                            .padding(.vertical, 5)
                        
                        HStack {
                            VStack(alignment: .leading){
                                Text("Explain Situation")
                                    .font(.custom("renner", size: 24))
                                    .bold()
                                    .padding(.bottom,3)
                                
                                Text("Declare the surroundings and patient status. These will be auto-report to a hospital")
                                    .font(.custom("renner", size: 18))
                            }
                            
                            
                            Spacer()
                        }
                        .frame(width: 370)
                        .padding(.bottom, 16)
                        
                        VStack(spacing: 20) {
                            // Gender Section
                            HStack {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Gender:")
                                        .font(.custom("renner", size: 25))
                                        .bold()
                                    HStack{
                                        ForEach(gender, id: \.self) { gender in
                                            selectButton(label: gender,
                                                         isSelected: selectGender == gender,
                                                         fontSize: 16,
                                                         buttonSize: 20) {
                                                selectGender = gender
                                            }
                                        }
                                    }
                                }
                                Spacer()
                            }
                            
                            // Age Section
                            HStack {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Age:")
                                        .font(.custom("renner", size: 25))
                                        .bold()
                                    HStack{
                                        ForEach(age, id: \.self) { age in
                                            selectButton(label: age,
                                                         isSelected: selectAge == age,
                                                         fontSize: 16,
                                                         buttonSize: 20) {
                                                selectAge = age
                                            }
                                        }
                                    }
                                }
                                Spacer()
                            }
                            
                            // Patients Section
                            HStack {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Patients:")
                                        .font(.custom("renner", size: 25))
                                        .bold()
                                    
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
                                Spacer()
                            }
                            
                            // Condition Section
                            HStack {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Condition:")
                                        .font(.custom("renner", size: 25))
                                        .bold()
                                    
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
                                Spacer()
                            }
                            
                            // Bystander Section
                            HStack {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text("Bystander:")
                                        .font(.custom("renner", size: 25))
                                        .bold()
                                    
                                    VStack(alignment: .leading, spacing: 5) {
                                        HStack {
                                            selectButton(label: "Alone",
                                                         isSelected: selectBystanders == "Alone",
                                                         fontSize: 16,
                                                         buttonSize: 20) {
                                                selectBystanders = "Alone"
                                            }
                                            
                                            selectButton(label: "2-3",
                                                         isSelected: selectBystanders == "2 to 3",
                                                         fontSize: 16,
                                                         buttonSize: 20) {
                                                selectBystanders = "2 to 3"
                                            }
                                        }
                                        .padding(.bottom, 5)
                                        
                                        HStack {
                                            selectButton(label: "4+",
                                                         isSelected: selectBystanders == "4+",
                                                         fontSize: 16,
                                                         buttonSize: 20) {
                                                selectBystanders = "4+"
                                            }
                                        }
                                    }
                                }
                                Spacer()
                            }
                            
                            NavigationLink("Report Incident", destination: CallAmbulanceView(
                                selectGender: selectGender,
                                selectAge: selectAge,
                                selectPatients: selectPatients,
                                selectCondition: selectCondition,
                                selectBystanders: selectBystanders))
                            .font(.custom("renner", size: 20))
                            .bold()
                            .foregroundStyle(Color.colorBackground)
                            .frame(width: 370, height: 75)
                            .background(Color.color1)
                            .cornerRadius(175 * cornerRadiusRatio)
                            
                            Rectangle()
                                .frame(width: 300, height: 1)
                                .foregroundStyle(Color.color2)
                                .padding(.vertical, 5) 
                            
                            HStack {
                                VStack(alignment: .leading){
                                    Text("Start Rescue")
                                        .font(.custom("renner", size: 24))
                                        .bold()
                                        .padding(.bottom,3)
                                    
                                    Text("Start performing CPR while waiting for an ambulance")
                                        .font(.custom("renner", size: 18))
                                }
                                
                                
                                Spacer()
                            }
                            .frame(width: 370)
                            .padding(.bottom, 5)
                            
                            Button(action: { goToInstruction = true }) {
                                Text("Start")
                                    .font(.custom("renner", size: 22))
                                    .bold()
                                    .foregroundStyle(Color.colorBackground)
                                    .frame(width: 370, height: 75)
                                    .background(Color.color3)
                                    .cornerRadius(175 * cornerRadiusRatio)
                            }
                        }
                        .frame(width: 370)
                        
                        
                        NavigationLink("", destination: InstructionView(bystanders: getByStanders()), isActive: $goToInstruction)
                        
                        NavigationLink("", destination: NoInternetView(selectedText: "Find an AED and a trained person to do CPR"), isActive: $showAED)
                    }
                    Spacer()
                }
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
