//
//  testapppApp.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//

import SwiftUI

@main
struct testapppApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var adsManager = InterstitialAdsManager()
    @StateObject private var revenueCatManager = RevenueCatManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(adsManager)
                .environmentObject(revenueCatManager)
                .onAppear {
                    if !revenueCatManager.isPremium {
                        adsManager.loadInterstitialAd()
                    }
                }
        }
    }
}
