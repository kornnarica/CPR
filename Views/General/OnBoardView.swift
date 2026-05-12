//
//  OnBoardView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 9/2/2568 BE.
//

import SwiftUI

struct OnBoardView: View {
    @State private var goToHome = false
    var body: some View {
        NavigationStack {
            ZStack{
                Color.colorBackground
                    .ignoresSafeArea()
                VStack{
                    Image(systemName:"speaker.3.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .foregroundStyle(Color.colorText1)
                    
                    Text("This app uses sound\nPlease ensure your device's sound is turned on")
                        .multilineTextAlignment(.center)
                        .font(.custom("renner", size: 30))
                        .foregroundStyle(Color.colorText1)
                }
                .padding(18)
                NavigationLink("", destination:  HomePage(), isActive: $goToHome)
            }
        }
        .onAppear{
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                goToHome = true
            }
        }
    }
}

#Preview {
    OnBoardView()
}
