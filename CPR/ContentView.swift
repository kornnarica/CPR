//
//  ContentView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 27/10/2567 BE.
//

import SwiftUI

struct selectButton: View {
    var label: String
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: isSelected ? "circle.fill" : "circle")
                    .resizable()
                    .frame(width: 30, height: 30)
                    .foregroundStyle(Color.color1)
                Text(label)
                    .padding(.leading, 10)
            }
        }
    }
}

struct ContentView: View {
    @State var showChecklist: Bool = false
    @State private var goToInstruction = false
    @State var findAED = false
    @State var showAED: Bool = false
    @State private var selectGender: String = ""
    @State private var selectAge: String = ""
    @State private var selectPatients: String = ""
    @State private var selectCondition: String = ""
    @State private var selectBystanders: String = ""
    
    let gender = ["Male", "Female"]
    let age = ["Adult", "Child"]
    let patient = ["1", "2", "3+"]
    let condition = ["normal","gasping", "not breathing"]
    let bystanders = ["alone", "2-5", "6+"]
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                Button {
                    showAED = true
                } label: {
                    Text("Find Help")
                        .font(.title3)
                        .bold()
                        .frame(maxWidth: 150, maxHeight: 50)
                        .background(Color.colorText1)
                        .cornerRadius(20)
                        .foregroundStyle(Color.colorBackground)
                }
                .padding(.bottom, 100)
                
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
                    HStack {
                        Text("Gender:")
                            .font(.headline)
                        ForEach(gender, id: \.self) { gender in
                            selectButton(label: gender, isSelected: selectGender == gender) {
                                selectGender = gender
                            }
                        }
                    }
                    
                    // Age Section
                    HStack {
                        Text("Age:")
                            .font(.headline)
                        ForEach(age, id: \.self) { age in
                            selectButton(label: age, isSelected: selectAge == age) {
                                selectAge = age
                            }
                        }
                    }
                    
                    // Number of Patients Section
                    HStack {
                        Text("Patients:")
                            .font(.headline)
                        ForEach(patient, id: \.self) { patient in
                            selectButton(label: patient, isSelected: selectPatients == patient) {
                                selectPatients = patient
                            }
                        }
                    }
                    
                    // Condition Section
                    HStack {
                        Text("Condition:")
                            .font(.headline)
                        ForEach(condition, id: \.self) { condition in
                            selectButton(label: condition, isSelected: selectCondition == condition) {
                                selectCondition = condition
                            }
                        }
                    }
                    
                    // Number of Bystanders Section
                    HStack {
                        Text("Bystanders:")
                            .font(.headline)
                        ForEach(bystanders, id: \.self) { bystander in
                            selectButton(label: bystander, isSelected: selectBystanders == bystander) {
                                selectBystanders = bystander
                            }
                        }
                    }
                    
                    // Call Ambulance Button
                    Button {
                        // Action to call an ambulance
                    } label: {
                        Text("Call Ambulance")
                            .font(.title2)
                            .bold()
                            .frame(maxWidth: .infinity, maxHeight: 50)
                            .background(Color.colorText1)
                            .cornerRadius(20)
                            .foregroundStyle(Color.colorBackground)
                    }
                    .padding(20)
                    
                    // Divider
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                    
                    // Instructions Button
                    Button(action: { goToInstruction = true }) {
                        Text("Instructions")
                            .foregroundStyle(.white)
                            .fontWeight(.bold)
                            .frame(width: 300, height: 100)
                            .background(Color.color1)
                            .cornerRadius(10)
                    }
                }
            }
            
            NavigationLink("", destination: InstructionView(), isActive: $goToInstruction)
                .padding(10)
            
            if showAED {
                findAEDView(showAED: $showAED)
            }
        }
        .navigationTitle("EMERGENCY")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ContentView()
}
