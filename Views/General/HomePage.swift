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
    private let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        ZStack {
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
                
                Image("AppLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 250)
                
                Button(action: { goToTrain = true }) {
                    Text("Training Mode")
                        .font(.custom("Renner", size: 23))
                        .foregroundColor(Color.colorBackground)
                        .fontWeight(.bold)
                        .frame(width: 300, height: 100)
                        .background(Color.color3)
                        // Compute the corner radius based on the width using the defined ratio
                        .cornerRadius(300 * cornerRadiusRatio)
                }
                if #available(iOS 17.0, *) {
                    NavigationLink("", destination: TrainingView(), isActive: $goToTrain)
                        .padding(10)
                } else {
                    // Fallback on earlier versions
                }
                
                Button(action: { goToRescue = true }) {
                    Text("Rescue Mode")
                        .font(.custom("Renner", size: 23))
                        .foregroundColor(Color.colorBackground)
                        .fontWeight(.bold)
                        .frame(width: 300, height: 100)
                        .background(Color.color1)
                        .cornerRadius(300 * cornerRadiusRatio)
                }
            }
            
            NavigationLink("", destination: ContentView(), isActive: $goToRescue)
                .padding(10)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    HomePage()
}
