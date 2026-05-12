//
//  TrainingInstructionsView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 17/2/2568 BE.
//

import SwiftUI

struct TrainingInstructionsView: View {
    
    @Environment(\.presentationMode) var presentationMode
    
    private let cornerRadiusRatio: CGFloat = 20.0 / 300.0
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Text("CPR instructions")
                    .font(.custom("renner", size: 35))
                    .bold()
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Text("Put your hand in this position according the picture")
                    .font(.custom("renner", size: 25))
                    .foregroundStyle(Color.colorText1)
                    .bold()
                    .padding()
                    .frame(width: 400)
                    .cornerRadius(300 * cornerRadiusRatio)
                    .multilineTextAlignment(.center)
                
                Image("cpr4")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Button(action: {
                    self.presentationMode.wrappedValue.dismiss() // Go back action
                }) {
                    Text("Back")
                        .font(.custom("renner", size: 25))
                        .foregroundStyle(Color.colorBackground)
                        .bold()
                        .padding()
                        .frame(width: 300)
                        .background(Color.color3)
                        .cornerRadius(300 * cornerRadiusRatio)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    TrainingInstructionsView()
}
