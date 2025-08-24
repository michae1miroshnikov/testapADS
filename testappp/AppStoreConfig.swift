//
//  AppStoreConfig.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//

import Foundation

// MARK: - App Store Configuration
struct AppStoreConfig {
    
    // MARK: - App Information
    struct AppInfo {
        static let name = "Your App Name"
        static let bundleIdentifier = "com.yourcompany.yourapp"
        static let version = "1.0.0"
        static let buildNumber = "1"
    }
    
    // MARK: - App Store Metadata
    struct Metadata {
        static let appName = "Your App Name"
        static let subtitle = "Amazing app with premium features"
        static let description = """
        Discover the amazing features of our app!
        
        FREE FEATURES:
        • Basic functionality
        • Limited content access
        • Ad-supported experience
        
        PREMIUM FEATURES:
        • Remove all advertisements
        • Unlimited access to premium content
        • Priority customer support
        • Early access to new features
        • Exclusive premium-only content
        
        Choose from our flexible subscription options:
        • Monthly Premium: $4.99/month
        • Annual Premium: $39.99/year (Save 33%)
        • Lifetime Premium: $99.99 (One-time purchase)
        
        Download now and start your premium experience!
        """
        
        static let keywords = "premium,subscription,features,content,ad-free"
        static let category = "Lifestyle"
        static let subcategory = "Entertainment"
    }
    
    // MARK: - Pricing
    struct Pricing {
        static let monthlyPrice = "$4.99"
        static let yearlyPrice = "$39.99"
        static let lifetimePrice = "$99.99"
        static let removeAdsPrice = "$9.99"
    }
    
    // MARK: - Support Information
    struct Support {
        static let website = "https://yourapp.com"
        static let privacyPolicy = "https://yourapp.com/privacy"
        static let termsOfService = "https://yourapp.com/terms"
        static let supportEmail = "support@yourapp.com"
    }
    
    // MARK: - App Store Review Guidelines Compliance
    struct Compliance {
        static let hasInAppPurchases = true
        static let hasSubscriptions = true
        static let hasRestorePurchases = true
        static let hasPrivacyPolicy = true
        static let hasTermsOfService = true
        static let hasSupportContact = true
    }
}

// MARK: - App Store Review Checklist
extension AppStoreConfig {
    
    static func getReviewChecklist() -> [String] {
        return [
            "✅ App has proper app icon and launch screen",
            "✅ All in-app purchases are properly configured",
            "✅ Subscription terms and pricing are clearly displayed",
            "✅ Restore purchases functionality is implemented",
            "✅ Privacy policy and terms of service are accessible",
            "✅ Support contact information is provided",
            "✅ App doesn't crash during testing",
            "✅ All features work as described",
            "✅ No placeholder content remains",
            "✅ App follows Apple's Human Interface Guidelines",
            "✅ Proper error handling for network issues",
            "✅ App handles edge cases gracefully",
            "✅ No hardcoded test data in production build",
            "✅ App respects user privacy and data protection",
            "✅ Subscription cancellation is clearly explained"
        ]
    }
    
    static func getPreReleaseChecklist() -> [String] {
        return [
            "🔧 Replace test API keys with production keys",
            "🔧 Update bundle identifier to match App Store Connect",
            "🔧 Set proper version and build numbers",
            "🔧 Configure proper app icons and launch screen",
            "🔧 Test on multiple devices and iOS versions",
            "🔧 Verify all in-app purchases work in sandbox",
            "🔧 Test restore purchases functionality",
            "🔧 Ensure proper error handling",
            "🔧 Remove any debug code or test data",
            "🔧 Verify app performance and memory usage",
            "🔧 Test app in different network conditions",
            "🔧 Ensure accessibility features work properly",
            "🔧 Verify app works with different screen sizes",
            "🔧 Test app with different languages",
            "🔧 Ensure proper handling of background/foreground transitions"
        ]
    }
}
