//
//  BPMRingView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 9/5/26.
//

import SwiftUI

struct BPMRingView: View {
    var bpm: Int
    
    private let targetMin = 100
    private let targetMax = 120
    private let maxBPM = 150.0 // The scale of our ring
    
    private var ringColor: Color {
        if bpm == 0 { return Color.colorText2 }
        if bpm >= targetMin && bpm <= targetMax { return .green }
        return Color.color1
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: 12)
                .opacity(0.1)
                .foregroundStyle(Color.colorText1)
            
            Group {
                Marker(angle: .degrees(Double(targetMin) / maxBPM * 360 - 90))
                Marker(angle: .degrees(Double(targetMax) / maxBPM * 360 - 90))
            }
            .foregroundStyle(Color.colorText1.opacity(0.5))

            Circle()
                .trim(from: 0.0, to: min(CGFloat(Double(bpm) / maxBPM), 1.0))
                .stroke(style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .foregroundStyle(ringColor)
                .rotationEffect(Angle(degrees: 270.0))
                .animation(.easeInOut(duration: 0.5), value: bpm)
            
            VStack {
                Text("\(bpm)")
                    .font(.custom("Renner", size: 45))
                    .bold()
                Text("BPM")
                    .font(.custom("Renner", size: 18))
                    .foregroundStyle(Color.colorText2)
            }
        }
        .frame(width: 150, height: 150)
    }
}

struct Marker: View {
    let angle: Angle
    var body: some View {
        Rectangle()
            .frame(width: 2, height: 12)
            .offset(y: -75)
            .rotationEffect(angle)
    }
}

#Preview {
    BPMRingView(bpm: 120)
}
