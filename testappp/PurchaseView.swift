//
//  PurchaseView.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//

import SwiftUI
import RevenueCat

struct PurchaseView: View {
    @EnvironmentObject var revenueCatManager: RevenueCatManager
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 16) {
                        Image(systemName: "crown.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.yellow)
                        
                        Text("Upgrade to Premium")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Unlock all features and remove ads")
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 20)
                    
                    // Premium Features
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Premium Features")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        FeatureRow(icon: "checkmark.circle.fill", text: "Remove all advertisements")
                        FeatureRow(icon: "checkmark.circle.fill", text: "Unlimited access to premium content")
                        FeatureRow(icon: "checkmark.circle.fill", text: "Priority customer support")
                        FeatureRow(icon: "checkmark.circle.fill", text: "Early access to new features")
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Simple Purchase Option
                    VStack(spacing: 16) {
                        Text("Remove Ads")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Remove All Ads")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                    
                                    Text("One-time purchase")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                Text("$0.50")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.green)
                            }
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.green, lineWidth: 2)
                            )
                            .background(Color(.systemBackground))
                        }
                        
                        Button(action: {
                            revenueCatManager.purchaseRemoveAds()
                        }) {
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                Text("Remove Ads for $0.50")
                            }
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green)
                            .cornerRadius(12)
                        }
                        .disabled(revenueCatManager.isLoading)
                    }
                    
                    // Restore Purchases
                    Button("Restore Purchases") {
                        revenueCatManager.restorePurchases()
                    }
                    .foregroundColor(.blue)
                    .padding(.top, 20)
                    
                    // Terms and Privacy
                    VStack(spacing: 8) {
                        Text("By subscribing, you agree to our Terms of Service and Privacy Policy")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                        
                        HStack(spacing: 20) {
                            Button("Terms") {
                                // Open terms
                            }
                            .font(.caption)
                            .foregroundColor(.blue)
                            
                            Button("Privacy") {
                                // Open privacy policy
                            }
                            .font(.caption)
                            .foregroundColor(.blue)
                        }
                    }
                    .padding(.top, 20)
                }
                .padding()
            }
            .navigationTitle("Premium")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
        .onAppear {
            revenueCatManager.getOfferings()
        }
        .alert("Error", isPresented: .constant(revenueCatManager.errorMessage != nil)) {
            Button("OK") {
                revenueCatManager.errorMessage = nil
            }
        } message: {
            Text(revenueCatManager.errorMessage ?? "")
        }
        .overlay {
            if revenueCatManager.isLoading {
                LoadingOverlay()
            }
        }
    }
    
    private func purchasePackage(_ package: Package) {
        revenueCatManager.isLoading = true
        
        Purchases.shared.purchase(package: package) { [weak revenueCatManager] transaction, customerInfo, error, userCancelled in
            DispatchQueue.main.async {
                revenueCatManager?.isLoading = false
                
                if userCancelled {
                    revenueCatManager?.errorMessage = "Purchase cancelled"
                    return
                }
                
                if let error = error {
                    revenueCatManager?.errorMessage = "Purchase failed: \(error.localizedDescription)"
                    return
                }
                
                // Purchase successful
                revenueCatManager?.customerInfo = customerInfo
                revenueCatManager?.isPremium = customerInfo?.entitlements["premium"]?.isActive == true
                revenueCatManager?.errorMessage = nil
                
                // Dismiss the purchase view
                dismiss()
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .font(.system(size: 16, weight: .semibold))
            
            Text(text)
                .font(.body)
            
            Spacer()
        }
    }
}

struct SubscriptionCard: View {
    let package: Package
    let onPurchase: () -> Void
    
    private var isPopular: Bool {
        package.packageType == .annual
    }
    
    private var priceText: String {
        if let intro = package.storeProduct.introductoryDiscount {
            return "\(package.storeProduct.priceString) then \(intro.priceString)"
        } else {
            return package.storeProduct.priceString
        }
    }
    
    var body: some View {
        Button(action: onPurchase) {
            VStack(spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(packageTitle)
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Text(priceText)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    if isPopular {
                        Text("BEST VALUE")
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                }
                
                if let intro = package.storeProduct.introductoryDiscount {
                    Text("\(intro.periodNumberOfUnits) \(intro.periodUnit.description) free trial")
                        .font(.caption)
                        .foregroundColor(.green)
                        .fontWeight(.medium)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isPopular ? Color.blue : Color.gray.opacity(0.3), lineWidth: isPopular ? 2 : 1)
            )
            .background(Color(.systemBackground))
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var packageTitle: String {
        switch package.packageType {
        case .monthly:
            return "Monthly"
        case .annual:
            return "Annual"
        case .lifetime:
            return "Lifetime"
        default:
            return package.identifier
        }
    }
}

struct LoadingOverlay: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            
            VStack(spacing: 16) {
                ProgressView()
                    .scaleEffect(1.5)
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                
                Text("Processing...")
                    .font(.headline)
                    .foregroundColor(.white)
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemGray6))
            )
        }
    }
}



#Preview {
    PurchaseView()
        .environmentObject(RevenueCatManager.shared)
}
