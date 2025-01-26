//
//  ContentView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 27/10/2567 BE.
//

import SwiftUI

struct CheckListItem: Identifiable {
    var id: UUID = UUID()
    var title: String
    var checked: Bool
}

struct ContentView: View {
    @State var showChecklist: Bool = false
    @State private var goToInstruction = false
    @State var findAED = false
    @State var showAED: Bool = false  // Controls the showing of the findAEDView
    @State var checkList: [CheckListItem] = [
        CheckListItem(title: "Gender", checked: false),
        CheckListItem(title: "Adult/Child", checked: false),
        CheckListItem(title: "Situation", checked: false),
        CheckListItem(title: "Number of Patients", checked: false),
        CheckListItem(title: "Conditions", checked: false),
        CheckListItem(title: "Number of Bystanders", checked: false)
    ]
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    Text("Call Ambulance")
                        .bold()
                        .font(.title)
                        .foregroundStyle(Color.colorText1)
                    Spacer()
                }
                
                Button {
                    // Implement call ambulance action
                } label: {
                    Text("Call Ambulance")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(Color.colorText1)
                        .cornerRadius(20)
                        .foregroundStyle(Color.colorBackground)
                }
                
                Button{
                    showAED = true
                } label:{
                    Text("Find Help")
                        .font(.title3)
                        .bold()
                        .frame(maxWidth: 150, maxHeight: 50)
                        .background(Color.colorText1)
                        .cornerRadius(20)
                        .foregroundStyle(Color.colorBackground)
                }
                
                
                Button {
                    showChecklist = true
                } label: {
                    Text("View Checklist")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(Color.colorText1)
                }
                
                Spacer()
            }
            .padding(20)
            
            VStack {
                Spacer()
                Button(action: { goToInstruction = true }) {
                    Text("Instructions")
                        .foregroundStyle(.white)
                        .fontWeight(.bold)
                        .frame(width: 300, height: 100)
                        .background(Color.color1)
                        .cornerRadius(10)
                }
            }
            .padding(40)
            
            NavigationLink("", destination: InstructionView(), isActive: $goToInstruction)
                .padding(10)
            
            // Show the findAEDView overlay as a button
            if showAED {
                    findAEDView(showAED: $showAED)  // Wrap the view in a Button
                }

        }
        .navigationTitle("EMERGENCY")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showChecklist) {
            List {
                ForEach(0..<checkList.count) { i in
                    HStack {
                        Button {
                            checkList[i].checked.toggle()
                        } label: {
                            VStack {
                                if checkList[i].checked {
                                    Image(systemName: "circle.fill")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundStyle(Color.color1)
                                } else {
                                    Image(systemName: "circle")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundStyle(Color.color1)
                                }
                            }
                        }
                        Text(checkList[i].title)
                            .font(.title3)
                            .foregroundStyle(Color.colorText1)
                    }
                    .padding()
                }
            }
            .presentationDetents([.height(525), .large])
        }
        .onAppear {

        }
    }
}

#Preview {
    ContentView()
}
