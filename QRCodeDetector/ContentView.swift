//
// QRCodeDetector
// ContentView.swift
//
// Created by HiRO on 03/01/2026
// Copyright © 2026 ACME. All Rights Reserved.


import SwiftUI

struct ContentView: View {
    @State private var isScanning: Bool = false
    var body: some View {
        VStack {
            Button("Scan") {
                isScanning = true
            }
            .buttonStyle(.borderedProminent)
        }
        .sheet(isPresented: $isScanning) {
            ScanningView()
        }
    }
}

#Preview {
    ContentView()
}
