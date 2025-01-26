//
//  ViewModel.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 15/12/2567 BE.
//

import Foundation
import CoreImage
import UIKit

class ViewModel: ObservableObject{
    
    @Published var currentFrame: CGImage?
    @Published var predictedResult: String?
    @Published var confidenceLevelResult: Double?
    @Published var count: Int = 0
    @Published var cameraManager: CameraManager!
    
    var udResult: [String] = []
    
    var videoProcessingChain: VideoProcessingChain!
    
    init() {
        videoProcessingChain = VideoProcessingChain()
        videoProcessingChain.delegate = self
        
        cameraManager = CameraManager(delegate: self)
    }
}

extension ViewModel: VideoCaptureDelegate{
    func videoCapture(_ videoCapture: CameraManager, didCreate framePublisher: FramePublisher) {
        videoProcessingChain.upstreamFramePublisher = framePublisher
    }
}

extension ViewModel: VideoProcessingChainDelegate{
    
    func videoProcessingChain(_ chain: VideoProcessingChain, didDetect poses: [Pose]?, in frame: CGImage) {
        DispatchQueue.global(qos: .userInteractive).async {
            // Draw the poses onto the frame.
            self.drawPoses(poses, onto: frame)
        }
    }
    
    func videoProcessingChain(_ chain: VideoProcessingChain, didPredict actionPrediction: (ActionPrediction,ActionPrediction), for frames: Int) {
        predictedResult = actionPrediction.0.label
        confidenceLevelResult = actionPrediction.0.confidence
        print("\(actionPrediction.0.label) ==== \(actionPrediction.1.label)")
        
        if actionPrediction.1.label == "up"{
            udResult.append("up")
        }
        
        if actionPrediction.1.label == "down"{
            var result = udResult.contains(where: {$0 == "up"})
            if result == true{
                count += 1
                udResult.removeAll()
            }
        }
    }
    private func drawPoses(_ poses: [Pose]?, onto frame: CGImage) {
        // Create a default render format at a scale of 1:1.
        let renderFormat = UIGraphicsImageRendererFormat()
        renderFormat.scale = 1.0
        
        // Create a renderer with the same size as the frame.
        let frameSize = CGSize(width: frame.width, height: frame.height)
        let poseRenderer = UIGraphicsImageRenderer(size: frameSize,
                                                   format: renderFormat)
        
        // Draw the frame first and then draw pose wireframes on top of it.
        let frameWithPosesRendering = poseRenderer.image { rendererContext in
            // The`UIGraphicsImageRenderer` instance flips the Y-Axis presuming
            // we're drawing with UIKit's coordinate system and orientation.
            let cgContext = rendererContext.cgContext
            
            // Get the inverse of the current transform matrix (CTM).
            let inverse = cgContext.ctm.inverted()
            
            // Restore the Y-Axis by multiplying the CTM by its inverse to reset
            // the context's transform matrix to the identity.
            cgContext.concatenate(inverse)
            
            // Draw the camera image first as the background.
            let imageRectangle = CGRect(origin: .zero, size: frameSize)
            cgContext.draw(frame, in: imageRectangle)
            
            // Create a transform that converts the poses' normalized point
            // coordinates `[0.0, 1.0]` to properly fit the frame's size.
            let pointTransform = CGAffineTransform(scaleX: frameSize.width,
                                                   y: frameSize.height)
            
            guard let poses = poses else { return }
            
            // Draw all the poses Vision found in the frame.
            for pose in poses {
                // Draw each pose as a wireframe at the scale of the image.
                pose.drawWireframeToContext(cgContext, applying: pointTransform)
            }
        }
        
        // Update the UI's full-screen image view on the main thread.
        DispatchQueue.main.async {
            self.currentFrame = frameWithPosesRendering.cgImage
        }
    }
    
}
