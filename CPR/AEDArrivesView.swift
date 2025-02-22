//
//  AEDArrivesView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 2/2/2568 BE.
//

import SwiftUI

struct AEDArrivesView: View {
    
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
                
                Text("Open AED Box")
                    .font(.custom("renner", size: 35))
                    .bold()
                    .foregroundStyle(Color.colorText1)
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Text("Do according to the AED box\n Do not turn off app")
                    .font(.custom("renner", size: 25))
                    .bold()
                    .foregroundStyle(Color.colorText1)
                    .multilineTextAlignment(.center)
                
                Image("cprAED")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .cornerRadius(300 * cornerRadiusRatio)
                
                Button(action: {
                    self.presentationMode.wrappedValue.dismiss()  // Go back
                }) {
                    Text("Go back after \nAED delivers a shock")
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
    AEDArrivesView()
}
