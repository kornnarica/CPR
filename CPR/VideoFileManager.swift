//
//  VideoFileManager.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 16/2/2568 BE.
//

import SwiftUI
import Combine
import AVKit

class VideoFileManager: NSObject{
    private var framePublisher: PassthroughSubject<Frame, Never>?
    var output: AVPlayerItemVideoOutput!
    weak var delegate: VideoCaptureDelegate!
    
    init(delegate: VideoCaptureDelegate) {
        super.init()
        // Create a new passthrough subject that publishes frames to subscribers.
        let passthroughSubject = PassthroughSubject<Frame, Never>()
        
        // Keep a reference to the publisher.
        framePublisher = passthroughSubject
        
        // Create a generic publisher by type erasing the passthrough publisher.
        let genericFramePublisher = passthroughSubject.eraseToAnyPublisher()
        
        delegate.videoCapture(videoCapture: self, didCreate: genericFramePublisher)
                
    }
    
    @objc
        private func handleDisplayLink(_ displayLink: CADisplayLink) {
            
            DispatchQueue(label: "VideoFileReading", qos: .userInteractive).async{
                let nextTimeStamp = displayLink.timestamp + displayLink.duration
                let itemTime = self.output.itemTime(forHostTime: nextTimeStamp)
                guard self.output.hasNewPixelBuffer(forItemTime: itemTime) else {
                    return
                }
                guard let pixelBuffer = self.output.copyPixelBuffer(forItemTime: itemTime, itemTimeForDisplay: nil) else {
                    return
                }
                // Create sample buffer from pixel buffer
                var sampleBuffer: CMSampleBuffer?
                var formatDescription: CMVideoFormatDescription?
                CMVideoFormatDescriptionCreateForImageBuffer(allocator: nil, imageBuffer: pixelBuffer, formatDescriptionOut: &formatDescription)
                let duration = CMTime.invalid
                var timingInfo = CMSampleTimingInfo(duration: duration, presentationTimeStamp: itemTime, decodeTimeStamp: itemTime)
                CMSampleBufferCreateForImageBuffer(allocator: nil,
                                                   imageBuffer: pixelBuffer,
                                                   dataReady: true,
                                                   makeDataReadyCallback: nil,
                                                   refcon: nil,
                                                   formatDescription: formatDescription!,
                                                   sampleTiming: &timingInfo,
                                                   sampleBufferOut: &sampleBuffer)
                if let sampleBuffer = sampleBuffer {
                    self.framePublisher?.send(sampleBuffer)
                }
            }
        }
}

