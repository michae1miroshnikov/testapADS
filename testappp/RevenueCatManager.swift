//
//  RevenueCatManager.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//

import Foundation
import RevenueCat
import SwiftUI

class RevenueCatManager: NSObject, ObservableObject {
    
    // MARK: - Published Properties
    @Published var isPremium: Bool = false
    @Published var isLoading: Bool = false
    @Published var currentOffering: Offering?
    @Published var customerInfo: CustomerInfo?
    @Published var errorMessage: String?
    
    // MARK: - Product IDs
    private let removeAdsID = "12" // Product ID from App Store Connect
    
    // MARK: - Singleton
    static let shared = RevenueCatManager()
    
    override init() {
        super.init()
        setupRevenueCat()
    }
    
    // MARK: - Setup
    private func setupRevenueCat() {
        // Configure RevenueCat with your API key
        Purchases.configure(withAPIKey: RevenueCatConfig.apiKey)
        
        // Set delegate
        Purchases.shared.delegate = self
        
        // Check current subscription status
        checkSubscriptionStatus()
    }
    
    // MARK: - Subscription Status
    func checkSubscriptionStatus() {
        isLoading = true
        
        Purchases.shared.getCustomerInfo { [weak self] customerInfo, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if let error = error {
                    self?.errorMessage = "Error checking subscription: \(error.localizedDescription)"
                    return
                }
                
                self?.customerInfo = customerInfo
                self?.isPremium = customerInfo?.entitlements["premium"]?.isActive == true
            }
        }
    }
    
    // MARK: - Get Offerings
    func getOfferings() {
        isLoading = true
        
        Purchases.shared.getOfferings { [weak self] offerings, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if let error = error {
                    self?.errorMessage = "Error loading offerings: \(error.localizedDescription)"
                    return
                }
                
                self?.currentOffering = offerings?.current
            }
        }
    }
    
    // MARK: - Purchase Methods
    func purchaseRemoveAds() {
        purchasePackage(with: removeAdsID)
    }
    
    private func purchasePackage(with productID: String) {
        guard let offering = currentOffering,
              let package = offering.availablePackages.first(where: { $0.storeProduct.productIdentifier == productID }) else {
            errorMessage = "Package not available"
            return
        }
        
        isLoading = true
        
        Purchases.shared.purchase(package: package) { [weak self] transaction, customerInfo, error, userCancelled in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if userCancelled {
                    self?.errorMessage = "Purchase cancelled"
                    return
                }
                
                if let error = error {
                    self?.errorMessage = "Purchase failed: \(error.localizedDescription)"
                    return
                }
                
                // Purchase successful
                self?.customerInfo = customerInfo
                self?.isPremium = customerInfo?.entitlements[RevenueCatConfig.Entitlements.premium]?.isActive == true
                self?.errorMessage = nil
            }
        }
    }
    
    // MARK: - Restore Purchases
    func restorePurchases() {
        isLoading = true
        
        Purchases.shared.restorePurchases { [weak self] customerInfo, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if let error = error {
                    self?.errorMessage = "Restore failed: \(error.localizedDescription)"
                    return
                }
                
                self?.customerInfo = customerInfo
                self?.isPremium = customerInfo?.entitlements[RevenueCatConfig.Entitlements.premium]?.isActive == true
                self?.errorMessage = nil
            }
        }
    }
    


// MARK: - PurchasesDelegate
extension RevenueCatManager: PurchasesDelegate {
    func purchases(_ purchases: Purchases, receivedUpdated customerInfo: CustomerInfo) {
        DispatchQueue.main.async {
            self.customerInfo = customerInfo
            self.isPremium = customerInfo.entitlements[RevenueCatConfig.Entitlements.premium]?.isActive == true
        }
    }
    
    func purchases(_ purchases: Purchases, readyForPromotedProduct product: StoreProduct, purchase: @escaping StartPurchaseBlock) {
        purchase { [weak self] transaction, customerInfo, error, userCancelled in
            DispatchQueue.main.async {
                if let error = error {
                    self?.errorMessage = "Promoted purchase failed: \(error.localizedDescription)"
                } else {
                    self?.customerInfo = customerInfo
                    self?.isPremium = customerInfo?.entitlements[RevenueCatConfig.Entitlements.premium]?.isActive == true
                }
            }
        }
    }
}
