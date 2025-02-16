//
//  VideoViewModel.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 16/2/2568 BE.
//

import Foundation
import CoreImage
import UIKit
import AVFoundation
import AVKit

class VideoViewModel: ObservableObject {
    
    @Published var currentFrame: CGImage?
    @Published var predictedResult: String?
    @Published var confidenceLevelResult: Double?
    @Published var count: Int = 0
    @Published var fileManager: VideoFileManager!
    @Published var cprSpeedFeedback: String = "Perform CPR at 100-120 BPM"
    @Published var cprBPM: String = "0"  // This will display the BPM speed
    var timer: Timer?
    var countSecond = 0
    var output: AVPlayerItemVideoOutput!
    private let minTargetBPM = 100
    private let maxTargetBPM = 120
    
    var udResult: [String] = [] // Used to track "up" and "down" states
    
    var videoProcessingChain: VideoProcessingChain!
    
    init(output: AVPlayerItemVideoOutput) {
        self.output = output
        videoProcessingChain = VideoProcessingChain()
        videoProcessingChain.delegate = self
        fileManager = VideoFileManager(delegate: self)
        fileManager.output = output
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: { _ in
            self.countSecond += 1
        })
    }
}

extension VideoViewModel: VideoCaptureDelegate {
    func videoCapture(videoCapture: VideoFileManager, didCreate framePublisher: FramePublisher) {
        videoProcessingChain.upstreamFramePublisher = framePublisher
    }
    
    func videoCapture(_ videoCapture: CameraManager, didCreate framePublisher: FramePublisher) {
    
    }
}

extension VideoViewModel: VideoProcessingChainDelegate {
    func videoProcessingChain(_ chain: VideoProcessingChain, didDetect poses: [Pose]?, in frame: CGImage) {
        DispatchQueue.global(qos: .userInteractive).async {
            // Draw the poses onto the frame.
            self.drawPoses(poses, onto: frame)
        }
    }
    
    func videoProcessingChain(_ chain: VideoProcessingChain, didPredict actionPrediction: (ActionPrediction, ActionPrediction), for frames: Int) {
        predictedResult = actionPrediction.0.label
        confidenceLevelResult = actionPrediction.0.confidence
        print("\(actionPrediction.0.label) ==== \(actionPrediction.1.label)")
        
        // if actionPrediction.1.label == "up" {
        //     lastUpTimestamp = Date().timeIntervalSince1970 // Record the "up" timestamp
        // }
        
        // if actionPrediction.1.label == "down" {
        //     if let upTime = lastUpTimestamp { // Ensure there's a previous "up" event
        //         lastDownTimestamp = Date().timeIntervalSince1970
        //         let interval = lastDownTimestamp! - upTime
        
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
        
        // Calculate BPM
        let BPM = (count * 60)/countSecond // Convert interval (seconds) to BPM
        
        // Display the BPM
        cprBPM = "\(BPM)"
        
        // Provide feedback based on the speed
        if BPM < minTargetBPM {
            cprSpeedFeedback = "CPR too slow!"
        } else if BPM > maxTargetBPM {
            cprSpeedFeedback = "CPR too fast!"
        } else {
            cprSpeedFeedback = "CPR speed is correct!"
        }
    }
    private func drawPoses(_ poses: [Pose]?, onto frame: CGImage) {
        // Create a default render format at a scale of 1:1.
        let renderFormat = UIGraphicsImageRendererFormat()
        renderFormat.scale = 1.0
        
        // Create a renderer with the same size as the frame.
        let frameSize = CGSize(width: frame.width, height: frame.height)
        let poseRenderer = UIGraphicsImageRenderer(size: frameSize, format: renderFormat)
        
        // Draw the frame first and then draw pose wireframes on top of it.
        let frameWithPosesRendering = poseRenderer.image { rendererContext in
            // The UIGraphicsImageRenderer instance flips the Y-Axis presuming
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
            // coordinates [0.0, 1.0] to properly fit the frame's size.
            let pointTransform = CGAffineTransform(scaleX: frameSize.width, y: frameSize.height)
            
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
