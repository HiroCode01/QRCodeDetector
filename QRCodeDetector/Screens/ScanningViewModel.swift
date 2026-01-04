//
// QRCodeDetector
// ScanningViewModel.swift
//
// Created by HiRO on 03/01/2026
// Copyright © 2026 ACME. All Rights Reserved.


import Combine
import SwiftUI

final class ScanningViewModel: ObservableObject {
    @Published var scannedQRCode: String = ""
    @Published var detectedCorners: [CGPoint] = []
    
    func copyToClipboard() {
        UIPasteboard.general.string = scannedQRCode
        
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred(intensity: 0.5)
    }
}
