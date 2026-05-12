//
//  CPRApp.swift
//  CPR
//
//  Created by Kornpong Swatdipong on 27/10/2567 BE.
//

import SwiftUI
@main
struct CPRApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @Environment(\.scenePhase) private var scenePhase  // Add this to track scene phases

    init() {
        UIApplication.shared.isIdleTimerDisabled = true
    }
    
    var body: some Scene {
        WindowGroup {
            OnBoardView()
                .preferredColorScheme(.light)
                .onChange(of: scenePhase) { phase in
                    switch phase {
                    case .background:
                        UIApplication.shared.isIdleTimerDisabled = false
                    case .active:
                        UIApplication.shared.isIdleTimerDisabled = true
                    default:
                        break
                    }
                }
        }
    }
}
