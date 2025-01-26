//
//  TrainingView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 15/12/2567 BE.
//

import SwiftUI
import UIKit

struct TrainingView: View {
    
    @StateObject var viewModel = ViewModel()
    
    var body: some View {
        GeometryReader { geometry in
            ZStack{
                if let currentFrame = viewModel.currentFrame {
                    Image(decorative: currentFrame, scale: 1)
                        .resizable()
                        .ignoresSafeArea()
                        .frame(width: geometry.size.width ,height: geometry.size.height)
                }
                
                VStack{
                    
                    Spacer()
                    Text(viewModel.predictedResult ?? "No Result")
                        .font(.title)
                        .bold()
                    Text("\(viewModel.confidenceLevelResult ?? -1)")
                        .font(.title3)
                    Text("\(viewModel.count)")
                }
            }
        }
//        .onAppear{
//            DispatchQueue.main.async{
//                AppDelegate.orientationLock = UIInterfaceOrientationMask.landscapeLeft
//                UIDevice.current.setValue(UIDeviceOrientation.landscapeLeft.rawValue, forKey: "orientation")
//                UIViewController.attemptRotationToDeviceOrientation()
//            }
//        }
//        .onDisappear{
//            DispatchQueue.main.async{
//                AppDelegate.orientationLock = UIInterfaceOrientationMask.portrait
//                UIDevice.current.setValue(UIDeviceOrientation.portrait.rawValue, forKey: "orientation")
//            }
//        }
    }
}


#Preview {
    TrainingView()
}
