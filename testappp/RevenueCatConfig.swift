//
//  RevenueCatConfig.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//

import Foundation

// MARK: - RevenueCat Configuration
struct RevenueCatConfig {
    
    // MARK: - API Keys
    static let apiKey = "appl_YOUR_REAL_API_KEY_HERE" // Replace with your actual API key from RevenueCat Dashboard Project Settings → API Keys
    
    // MARK: - Product Identifiers
    struct ProductIDs {
        static let removeAds = "12" // Product ID from App Store Connect
    }
    
    // MARK: - Entitlement Identifiers
    struct Entitlements {
        static let premium = "premium"
        static let removeAds = "remove_ads"
    }
    
    // MARK: - Offering Identifiers
    struct Offerings {
        static let main = "main"
        static let premium = "premium"
    }
    
    // MARK: - Feature Flags
    struct Features {
        static let showAds = "show_ads"
        static let premiumContent = "premium_content"
        static let advancedFeatures = "advanced_features"
    }
}



// MARK: - Entitlement Configuration
extension RevenueCatConfig {
    
    static func getEntitlementConfiguration() -> [String: Any] {
        return [
            Entitlements.premium: [
                "description": "Premium subscription with all features",
                "features": [
                    "remove_ads",
                    "premium_content",
                    "priority_support",
                    "early_access"
                ]
            ],
            Entitlements.removeAds: [
                "description": "Remove all advertisements",
                "features": [
                    "remove_ads"
                ]
            ]
        ]
    }
}
