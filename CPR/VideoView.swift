//
//  VideoView.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 16/2/2568 BE.
//

import SwiftUI
import AVKit

struct VideoView: View {
    let asset = AVURLAsset(url: Bundle.main.url(forResource: "sample1", withExtension: "MP4")!)
    @State private var playerItem: AVPlayerItem!
    @State private var player: AVPlayer!
    @State private var output: AVPlayerItemVideoOutput!
    @State var viewModel: VideoViewModel!
    var body: some View {
        VStack{
            VideoPlayer(player: player)
                .frame(height: 1000)
        }
        .onAppear{
            output = AVPlayerItemVideoOutput(pixelBufferAttributes: [String(kCVPixelBufferPixelFormatTypeKey): kCVPixelFormatType_420YpCbCr8BiPlanarFullRange])
            viewModel = VideoViewModel(output: output)
            playerItem = AVPlayerItem(asset: asset)
            player = AVPlayer(playerItem: playerItem)
            playerItem.add(output)
            player.play()
        }
    }
}

#Preview {
    VideoView()
}
