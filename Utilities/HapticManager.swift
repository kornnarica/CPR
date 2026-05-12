//
//  HapticManager.swift
//  RescueReady
//
//  Created by Kornpong Swatdipong on 12/5/26.
//


//
//  HapticManager.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 9/5/26.
//


import UIKit

struct HapticManager {
    static let shared = HapticManager()
    
    // Impact feedback for the metronome beat
    func playBeatImpact() {
        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.prepare() // Wakes up the haptic engine to reduce latency
        generator.impactOccurred()
    }
    
    // Notification feedback for errors or completions
    func playNotification(type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
}
