//
//  AEDArrivesView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 2/2/2568 BE.
//

import SwiftUI

struct AEDArrivesView: View {
//    @Binding var showButton: Bool
    
    var body: some View {
        ZStack {
            Color.colorBackground
                .ignoresSafeArea()
            
            VStack {
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                
                Text("Open CPR Box")
                    .font(.custom("renner", size: 35))
                    .bold()
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                
                Image("cprAED")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                
                // Show the mouth blow button if it's still active
//                if showButton {
//                    Button("2 Mouth Blows (Optional)") {
//                        withAnimation {
//                            showButton = false  // Hide after pressing
//                        }
//                    }
//                    .foregroundStyle(Color.colorBackground)
//                    .font(.custom("renner", size: 30))
//                    .bold()
//                    .padding()
//                    .background(Color.color3)
//                    .cornerRadius(40)
//                    .transition(.scale)
//                }
            }
        }
    }
}



#Preview {
//    AEDArrivesView(showButton: .constant(true))
    AEDArrivesView()
}
