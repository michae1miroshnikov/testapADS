//
//  InterstitialAdsManager.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//
import GoogleMobileAds
import UIKit

class AppDelegate:NSObject,UIApplicationDelegate{
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        MobileAds.initialize()
        return true
    }
}

class InterstitialAdsManager: NSObject, FullScreenContentDelegate, ObservableObject {
    
    // Properties
   @Published var interstitialAdLoaded:Bool = false
    var interstitialAd:InterstitialAd?
    
    override init() {
        super.init()
    }
    
    // Load InterstitialAd
    func loadInterstitialAd(){
        // Ensure we're on the main thread for UI updates
        DispatchQueue.main.async {
            self.interstitialAdLoaded = false
        }
        
        // Use test ad unit ID for development
        InterstitialAd.load(with: "ca-app-pub-3940256099942544/4411468910", request: Request()) { [weak self] add, error in
            guard let self = self else {return}
            
            DispatchQueue.main.async {
                if let error = error{
                    print("🔴: \(error.localizedDescription)")
                    self.interstitialAdLoaded = false
                    return
                }
                print("🟢: Loading succeeded")
                self.interstitialAdLoaded = true
                self.interstitialAd = add
                self.interstitialAd?.fullScreenContentDelegate = self
            }
        }
    }
    
    // Display InterstitialAd
    func displayInterstitialAd(){
        // Check if user is premium (no ads for premium users)
        if RevenueCatManager.shared.isPremium {
            print("🟢: Premium user - no ads shown")
            return
        }
        
        let scenes = UIApplication.shared.connectedScenes
        let windowScene = scenes.first as? UIWindowScene
        guard let root = windowScene?.windows.first?.rootViewController else {
            print("🔴: Could not find root view controller")
            return
        }
        if let add = interstitialAd{
            add.present(from: root)
            self.interstitialAdLoaded = false
        }else{
            print("🔵: Ad wasn't ready")
            self.interstitialAdLoaded = false
            self.loadInterstitialAd()
        }
    }
    
    // Failure notification
    func ad(_ ad: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("🟡: Failed to display interstitial ad")
        self.loadInterstitialAd()
    }
    
    // Indicate notification
    func adWillPresentFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("🤩: Displayed an interstitial ad")
        self.interstitialAdLoaded = false
    }
    
    // Close notification
    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("😔: Interstitial ad closed")
        // Reload the ad after it's dismissed
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.loadInterstitialAd()
        }
    }
}
