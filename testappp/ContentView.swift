//
//  ContentView.swift
//  testappp
//
//  Created by Michael Miroshnikov on 23/08/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var adsManager: InterstitialAdsManager
    @EnvironmentObject var revenueCatManager: RevenueCatManager
    @State private var showingPurchaseView = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                // Header with premium status
                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "globe")
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        
                        Spacer()
                        
                        if revenueCatManager.isPremium {
                            HStack(spacing: 4) {
                                Image(systemName: "crown.fill")
                                    .foregroundColor(.yellow)
                                Text("Premium")
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.yellow)
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.yellow.opacity(0.2))
                            .cornerRadius(8)
                        }
                    }
                    
                    Text("Hello, world!")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    if revenueCatManager.isPremium {
                        Text("Welcome back, Premium user! 🎉")
                            .font(.subheadline)
                            .foregroundColor(.green)
                    } else {
                        Text("Upgrade to Premium for the best experience")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                
                // Premium features preview
                if !revenueCatManager.isPremium {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Premium Features")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        FeaturePreviewRow(icon: "xmark.circle.fill", text: "Remove all ads", isAvailable: false)
                        FeaturePreviewRow(icon: "checkmark.circle.fill", text: "Unlimited content", isAvailable: false)
                        FeaturePreviewRow(icon: "checkmark.circle.fill", text: "Priority support", isAvailable: false)
                        
                        Button(action: {
                            showingPurchaseView = true
                        }) {
                            HStack {
                                Image(systemName: "crown.fill")
                                Text("Upgrade to Premium")
                            }
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.yellow)
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Ad section (only for non-premium users)
                if !revenueCatManager.isPremium {
                    VStack(spacing: 16) {
                        Text("Advertisement")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        
                        Button(action: {
                            adsManager.displayInterstitialAd()
                        }) {
                            VStack(spacing: 8) {
                                Image(systemName: "play.circle.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(.blue)
                                
                                Text(adsManager.interstitialAdLoaded ? "Watch Ad" : "Loading Ad...")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(adsManager.interstitialAdLoaded ? Color.blue : Color.gray)
                            .cornerRadius(12)
                        }
                        .disabled(!adsManager.interstitialAdLoaded)
                        
                        if !adsManager.interstitialAdLoaded {
                            VStack(spacing: 8) {
                                ProgressView()
                                    .scaleEffect(0.8)
                                
                                Button("Retry Loading Ad") {
                                    adsManager.loadInterstitialAd()
                                }
                                .foregroundColor(.blue)
                                .font(.caption)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Premium content (only for premium users)
                if revenueCatManager.isPremium {
                    VStack(spacing: 16) {
                        Text("Premium Content")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            PremiumContentCard(
                                icon: "star.fill",
                                title: "Exclusive Feature 1",
                                description: "This is only available for premium users"
                            )
                            
                            PremiumContentCard(
                                icon: "bolt.fill",
                                title: "Exclusive Feature 2",
                                description: "Another premium-only feature"
                            )
                            
                            PremiumContentCard(
                                icon: "heart.fill",
                                title: "Exclusive Feature 3",
                                description: "Special content for premium subscribers"
                            )
                        }
                    }
                    .padding()
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(12)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("My App")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if !revenueCatManager.isPremium {
                        Button("Premium") {
                            showingPurchaseView = true
                        }
                        .foregroundColor(.yellow)
                        .fontWeight(.semibold)
                    }
                }
            }
        }
        .sheet(isPresented: $showingPurchaseView) {
            PurchaseView()
                .environmentObject(revenueCatManager)
        }
        .alert("Error", isPresented: .constant(revenueCatManager.errorMessage != nil)) {
            Button("OK") {
                revenueCatManager.errorMessage = nil
            }
        } message: {
            Text(revenueCatManager.errorMessage ?? "")
        }
    }
}

struct FeaturePreviewRow: View {
    let icon: String
    let text: String
    let isAvailable: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(isAvailable ? .green : .gray)
                .font(.system(size: 16, weight: .semibold))
            
            Text(text)
                .font(.body)
                .foregroundColor(isAvailable ? .primary : .secondary)
            
            Spacer()
        }
    }
}

struct PremiumContentCard: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.green)
                .frame(width: 40, height: 40)
                .background(Color.green.opacity(0.2))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

#Preview {
    ContentView()
        .environmentObject(InterstitialAdsManager())
}
