//
// QRCodeDetector
// ScanningView.swift
//
// Created by HiRO on 03/01/2026
// Copyright © 2026 ACME. All Rights Reserved.


import SwiftUI

struct ScanningView: View {
    @StateObject var viewModel = ScanningViewModel()
    
    var body: some View {
        ZStack {
            ScannerView(scannedQRCode: $viewModel.scannedQRCode, detectedCorners: $viewModel.detectedCorners)
            
            VStack {
                Spacer()
                
                if !viewModel.scannedQRCode.isEmpty {
                    Text("\(viewModel.scannedQRCode)")
                        .font(.title3)
                        .foregroundStyle(.white)
                        .padding()
                        .background(.black.opacity(0.5))
                        .clipShape(.rect(cornerRadius: 10))
                        .onLongPressGesture(perform: viewModel.copyToClipboard)
                }
            }
            .padding(.bottom, 50)
            
            BoundingBoxShape(corners: viewModel.detectedCorners)
                .stroke(viewModel.detectedCorners.isEmpty ? Color.white : Color.green, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
                .animation(.easeInOut(duration: 0.1), value: viewModel.detectedCorners)
        }
        .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    ScanningView()
}

struct BoundingBoxShape: Shape {
    var corners: [CGPoint]
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        if corners.count > 1 {
            path.move(to: corners[0])
            
            for i in 1..<corners.count {
                path.addLine(to: corners[i])
            }
            
            path.closeSubpath()
            
            return path
        } else {
            let width = rect.width * 0.6
            let height = rect.height * 0.3
            
            let box = CGRect(
                x: (rect.width - width) / 2,
                y: (rect.height - height) / 2,
                width: width,
                height: height
            )
            
            path.addRect(box)
        }
        return path
    }
    
    var animatableData: AnimatablePair<Double, Double> {
            get { AnimatablePair(0, 0) }
            set { }
        }
}
