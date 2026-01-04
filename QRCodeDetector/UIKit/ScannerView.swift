//
// QRCodeDetector
// ScannerView.swift
//
// Created by HiRO on 03/01/2026
// Copyright © 2026 ACME. All Rights Reserved.


import SwiftUI

struct ScannerView: UIViewControllerRepresentable {
    @Binding var scannedQRCode: String
    @Binding var detectedCorners: [CGPoint]
    
    func makeUIViewController(context: Context) -> ScannerViewController {
        ScannerViewController(delegate: context.coordinator)
    }
    
    func updateUIViewController(_ uiViewController: ScannerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(scannerView: self)
    }
    
    final class Coordinator: NSObject, ScannerViewControllerDelegate {
        private let scannerView: ScannerView
        
        init(scannerView: ScannerView) {
            self.scannerView = scannerView
        }
        
        func didScan(qrcode: String) {
            scannerView.scannedQRCode = qrcode
        }
        
        func getCorners(corners: [CGPoint]) {
            scannerView.detectedCorners = corners
        }
    }
}
