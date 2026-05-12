//
//  StatCard.swift
//  RescueReady
//
//  Created by Kornpong Swatdipong on 12/5/26.
//


import SwiftUI

struct StatCard: View {
    var title: String
    var value: String
    var subValue: String?
    var color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text(title.uppercased())
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.secondary)
                .tracking(1.5)
            
            VStack(spacing: 2) {
                Text(value)
                    .font(.custom("Renner", size: 22))
                    .bold()
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)
                
                if let sub = subValue {
                    Text(sub)
                        .font(.system(size: 14, weight: .medium))
                        .opacity(0.8)
                }
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 85)
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .shadow(color: color.opacity(0.2), radius: 8, x: 0, y: 4)
        }
    }
}