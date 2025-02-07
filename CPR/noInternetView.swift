//
//  noInternetView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 7/2/2568 BE.
//

import SwiftUI

struct noInternetView: View {
    var selectedText: String
    
    var body: some View {
        ZStack{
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
                    .padding(.bottom, 10)
                
                Text(selectedText)
                    .font(.custom("Renner", size:selectedText == "Find AED and Person to do CPR" ? 28 : 40))
                    .foregroundColor(Color.colorBackground)
                    .fontWeight(.bold)
                    .frame(width: 300, height: selectedText == "Find AED and Person to do CPR" ? 120 : 100)
                    .background(Color.color2)
                    .cornerRadius(50)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.6)

                
                HStack{
                    Image(systemName: "wifi.slash")
                        .foregroundColor(Color.colorText1)
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                    
                    Text("No Internet Connection")
                        .foregroundColor(Color.colorText1)
                        .font(.custom("renner", size: 20))
                }
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .padding(10)
                
                Text("Since my app cannot access the internet, You are unable to use this function as intended. This function would only be effective if you are connected to the internet and would be able to seek assistance from other users who have this app installed on their devices.")
                    .font(.custom("Renner", size: 20))
                    .foregroundColor(Color.colorText1)
                    .frame(width: 300,height: .infinity)
                    .multilineTextAlignment(.center)
                
                Rectangle()
                    .frame(width: 300, height: 1)
                    .foregroundStyle(Color.color2)
                    .padding(10)
            }
        }
    }
}

#Preview {
    noInternetView(selectedText: "Find Person")
}
