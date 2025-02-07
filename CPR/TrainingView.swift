//
//  TrainingView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 15/12/2567 BE.
//

import SwiftUI
import UIKit
import CoreMotion

struct TrainingView: View {
    
    @StateObject var viewModel = ViewModel()
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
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
                    
                    if let currentFrame = viewModel.currentFrame {
                                           Image(decorative: currentFrame, scale: 1, orientation: Image.Orientation.left)
                                               .resizable()
                                               .scaledToFit()
                                               .frame(width: 350, height: 400)
                                               .background(.red)
                        
                        Rectangle()
                            .frame(width: 300, height: 1)
                            .foregroundStyle(Color.color2)
                    }
                    HStack {
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            Text(viewModel.predictedResult ?? "No Result")
                                .font(.custom("Renner", size: 20))
                                .bold()
                                .foregroundStyle(Color.colorBackground)
                        }
                        .padding(5)
                        
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            Text("\(viewModel.cprBPM)")
                                .font(.custom("Renner", size: 20))
                                .bold()
                                .foregroundStyle(Color.colorBackground)
                        }
                        .padding(5)
                        
                        ZStack {
                            Circle()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(Color.color1)
                            Text("\(viewModel.count)")
                                .font(.custom("Renner", size: 20))
                                .bold()
                                .foregroundStyle(Color.colorBackground)
                        }
                        .padding(5)
                    }
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                        .padding(10)
                    
                    Text("Feedback")
                        .font(.custom("Renner",size: 30))
                        .foregroundStyle(Color.colorBackground)
                    
                    ZStack{
                        Rectangle()
                            .frame(width: 300, height: 100)
                            .cornerRadius(50)
                            .foregroundStyle(Color.color3)
                        HStack{
                            Text(viewModel.cprSpeedFeedback)
                                .foregroundColor(Color.colorBackground)
                                .fontWeight(.bold)
                                .frame(width: 300, height: 100)
                                .background(Color.color3)
                                .cornerRadius(50)
                        }
                    }
                    Rectangle()
                        .frame(width: 300, height: 1)
                        .foregroundStyle(Color.color2)
                }
            }
        }
    }
}

#Preview {
    TrainingView()
}
