//
//  findAEDView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 21/1/2568 BE.
//

import SwiftUI

struct findAEDView: View {
    @Binding var showAED: Bool  // Bind the showAED state to control dismissal

    var body: some View {
        ZStack {
            // Background that detects taps to dismiss
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            
            VStack {
                VStack(spacing: 30) { // Increased spacing for larger layout
                    title
                    findBoth
                    HStack(spacing: 20) { // Two buttons next to each other
                        findAED
                        findPerson
                    }
                }
                .padding(.horizontal, 40) // Increased horizontal padding
                .padding(.vertical, 50)   // Increased vertical padding
                .background(background)
                .clipShape(RoundedRectangle(cornerRadius: 20))  // Rounded corners
                .shadow(color: Color.colorBackground.opacity(0.4), radius: 15, x: 0, y: 10)
                .padding(20)
                closePage
            }
        }
    }
}

private extension findAEDView {
    var background: some View {
        RoundedCorners(color: Color.color2, tl: 20, tr: 20, bl: 20, br: 20)
            .shadow(color: Color.colorBackground.opacity(0.4), radius: 15, x: 0, y: 10)
    }
    
    var title: some View {
        Text("Find Assistance")
            .font(.system(size: 36))  // Larger font for the title
            .bold()
            .foregroundColor(Color.colorText1)  // Title text color
            .padding(.bottom, 20) // Spacing below the title
    }
    
    var findBoth: some View {
        Button(action: {
            // Action for "Find AED and Someone to do CPR"
        }) {
            Text("Find AED and Person to do CPR")
                .frame(maxWidth: .infinity, maxHeight: 100) // Taller rectangle
                .background(Color.color1)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }
    
    var findAED: some View {
        Button(action: {
            // Action for the button
        }) {
            Text("Find AED")
                .frame(width: 150, height: 100) // Larger square-like size
                .background(Color.color1)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }
    
    var findPerson: some View {
        Button(action: {
            // Action for the button
        }) {
            Text("Find Person")
                .frame(width: 150, height: 100) // Larger square-like size
                .background(Color.color1)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
    }
    
    var closePage: some View{
        Button{
            showAED = false
        }label: {
            Image(systemName: "xmark.circle")
                .resizable()
                .foregroundStyle(Color.color1)
                .frame(width: 80,height: 80)
                .bold()
        }
    }
}

struct RoundedCorners: View {
    var color: Color = .blue
    var tl: CGFloat = 0.0
    var tr: CGFloat = 0.0
    var bl: CGFloat = 0.0
    var br: CGFloat = 0.0
    
    var body: some View {
        GeometryReader { geometry in
            Path { path in
                let w = geometry.size.width
                let h = geometry.size.height

                // Ensure corners are within bounds
                let tr = min(min(self.tr, h/2), w/2)
                let tl = min(min(self.tl, h/2), w/2)
                let bl = min(min(self.bl, h/2), w/2)
                let br = min(min(self.br, h/2), w/2)
                
                path.move(to: CGPoint(x: w / 2.0, y: 0))
                path.addLine(to: CGPoint(x: w - tr, y: 0))
                path.addArc(center: CGPoint(x: w - tr, y: tr), radius: tr, startAngle: Angle(degrees: -90), endAngle: Angle(degrees: 0), clockwise: false)
                path.addLine(to: CGPoint(x: w, y: h - br))
                path.addArc(center: CGPoint(x: w - br, y: h - br), radius: br, startAngle: Angle(degrees: 0), endAngle: Angle(degrees: 90), clockwise: false)
                path.addLine(to: CGPoint(x: bl, y: h))
                path.addArc(center: CGPoint(x: bl, y: h - bl), radius: bl, startAngle: Angle(degrees: 90), endAngle: Angle(degrees: 180), clockwise: false)
                path.addLine(to: CGPoint(x: 0, y: tl))
                path.addArc(center: CGPoint(x: tl, y: tl), radius: tl, startAngle: Angle(degrees: 180), endAngle: Angle(degrees: 270), clockwise: false)
                path.closeSubpath()
            }
            .fill(self.color)
        }
    }
}

struct ContentView_Preview: PreviewProvider {
    static var previews: some View {
        findAEDView(showAED: .constant(true))  // Preview with binding
    }
}
