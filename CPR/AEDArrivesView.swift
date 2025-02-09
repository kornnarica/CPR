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
                
                Text("Open AED Box")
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
            }
        }
    }
}



#Preview {
    AEDArrivesView()
}
