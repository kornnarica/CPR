/*
 See LICENSE folder for this sample’s licensing information.
 
 Abstract:
 Convenience class that configures the video capture session and
 creates a (video) frame publisher.
 */
import Foundation
import Combine
import AVFoundation
import CoreImage

typealias Frame = CMSampleBuffer
typealias FramePublisher = AnyPublisher<Frame, Never>

protocol VideoCaptureDelegate: AnyObject {
    /// Informs the delegate when the Video Capture creates a new publisher.
    func videoCapture(_ videoCapture: CameraManager,
                      didCreate framePublisher: FramePublisher)
    
    func videoCapture(videoCapture: VideoFileManager,
                      didCreate framePublisher: FramePublisher)
}

class CameraManager: NSObject {
    
    private let captureSession = AVCaptureSession()
    private var deviceInput: AVCaptureDeviceInput?
    private var videoOutput: AVCaptureVideoDataOutput?
    private let systemPreferredCamera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front)
    
    private var sessionQueue = DispatchQueue(label: "video.preview.session")
    
    private var framePublisher: PassthroughSubject<Frame, Never>?
    
    weak var delegate: VideoCaptureDelegate!
    
    private var isAuthorized: Bool {
        get async {
            let status = AVCaptureDevice.authorizationStatus(for: .video)
            
            // Determine if the user previously authorized camera access.
            var isAuthorized = status == .authorized
            
            // If the system hasn't determined the user's authorization status,
            // explicitly prompt them for approval.
            if status == .notDetermined {
                isAuthorized = await AVCaptureDevice.requestAccess(for: .video)
            }
            
            return isAuthorized
        }
    }
    
    private var addToPreviewStream: ((CGImage) -> Void)?
    
    lazy var previewStream: AsyncStream<CGImage> = {
        AsyncStream { continuation in
            addToPreviewStream = { cgImage in
                continuation.yield(cgImage)
            }
        }
    }()
    
    init(delegate: VideoCaptureDelegate) {
        super.init()
        // Create a new passthrough subject that publishes frames to subscribers.
        let passthroughSubject = PassthroughSubject<Frame, Never>()
        
        // Keep a reference to the publisher.
        framePublisher = passthroughSubject
        
        // Create a generic publisher by type erasing the passthrough publisher.
        let genericFramePublisher = passthroughSubject.eraseToAnyPublisher()
        
        delegate.videoCapture(self, didCreate: genericFramePublisher)
                
        Task {
            await configureSession()
            await startSession()
        }
    }
    
    private func configureSession() async {
        guard await isAuthorized,
              let systemPreferredCamera,
              let deviceInput = try? AVCaptureDeviceInput(device: systemPreferredCamera)
        else { return }
        
        captureSession.beginConfiguration()
        
        defer {
            self.captureSession.commitConfiguration()
        }
        
        // 4.
        let videoOutput = AVCaptureVideoDataOutput()
        videoOutput.setSampleBufferDelegate(self, queue: sessionQueue)
        
        // 5.
        guard captureSession.canAddInput(deviceInput) else {
            print("Unable to add device input to capture session.")
            return
        }
        
        // 6.
        guard captureSession.canAddOutput(videoOutput) else {
            print("Unable to add video output to capture session.")
            return
        }
        
        // 7.
        captureSession.addInput(deviceInput)
        captureSession.addOutput(videoOutput)
        
        if let connection = videoOutput.connection(with: .video) {
            connection.isVideoMirrored = true
        }
    }
    
    // 3.
    private func startSession() async {
        /// Checking authorization
        guard await isAuthorized else { return }
        /// Start the capture session flow of data
        captureSession.startRunning()
    }
}

extension CameraManager: AVCaptureVideoDataOutputSampleBufferDelegate {
    
    func captureOutput(_ output: AVCaptureOutput,
                       didOutput sampleBuffer: Frame,
                       from connection: AVCaptureConnection) {
        guard let currentFrame = sampleBuffer.cgImage else { return }
        addToPreviewStream?(currentFrame)
        framePublisher?.send(sampleBuffer)
    }
    
}

// MARK: - Frame Extension
extension Frame {
    
    var cgImage: CGImage? {
        let pixelBuffer: CVPixelBuffer? = CMSampleBufferGetImageBuffer(self)
        
        guard let imagePixelBuffer = pixelBuffer else {
            return nil
        }
                
        return CIImage(cvPixelBuffer: imagePixelBuffer).cgImage
    }
    
}

extension CIImage {
    
    var cgImage: CGImage? {
        let ciContext = CIContext()
        
        guard let cgImage = ciContext.createCGImage(self, from: self.extent) else {
            return nil
        }
        
        return cgImage
    }
    
}
