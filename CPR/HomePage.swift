//
//  HomePage.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 15/12/2567 BE.
//

import SwiftUI

struct HomePage: View {
    @State private var goToTrain = false
    @State private var goToRescue = false
    
    var body: some View {
        NavigationStack {
            ZStack{
                Color.colorBackground
                    .ignoresSafeArea()

                VStack {
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                        .padding(.top, 100)
                    
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                    
                    Image("appLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300,height: 250)
                    
                    Button(action: { goToTrain = true }) {
                        Text("Training Mode")
                            .font(.custom("Renner", size: 23))
                            .foregroundColor(Color.colorBackground)
                            .fontWeight(.bold)
                            .frame(width: 300,height: 100)
                            .background(Color.color3)
                            .cornerRadius(50)
                    }
                    NavigationLink("", destination:  TrainingView(), isActive: $goToTrain)
                        .padding(10)
                    
                    Button(action: { goToRescue = true }) {
                        Text("Rescue Mode")
                            .font(.custom("Renner", size: 23))
                            .foregroundColor(Color.colorBackground)
                            .fontWeight(.bold)
                            .frame(width: 300,height: 100)
                            .background(Color.color1)
                            .cornerRadius(50)
                    }
                    
                    Spacer()
                    
                    NavigationLink("", destination:  ContentView(), isActive: $goToRescue)
                        .padding(10)
                }
            }
        }
    }
}

#Preview {
    HomePage()
}
