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
                    
                    Image("AppLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 400,height: 400)
                    Button(action: { goToTrain = true }) {
                        Text("Training Mode")
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                            .frame(width: 300,height: 100)
                            .background(Color.color1)
                            .cornerRadius(10)
                    }
                    NavigationLink("", destination:  TrainingView(), isActive: $goToTrain)
                        .padding(10)
                    
                    Button(action: { goToRescue = true }) {
                        Text("Rescue Mode")
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                            .frame(width: 300,height: 100)
                            .background(Color.color1)
                            .cornerRadius(10)
                    }
                    NavigationLink("", destination:  ContentView(), isActive: $goToRescue)
                }
            }
        }
    }
}

#Preview {
    HomePage()
}
