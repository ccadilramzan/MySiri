//
//  CustomTopBar.swift
//  MySiri
//
//  Created by ADIL RAMZAN on 06/09/2025.
//

import SwiftUI

struct CustomTopBar: View {
    var title: String
    var onBack: () -> Void
    var onMenu: () -> Void
    
    var body: some View {
        HStack {
            // Back button
            Button(action: {
                onBack()
            }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.blue)
            }
            
            Spacer()
            
            Text(title)
                .font(.headline)
                .foregroundColor(.black)
            
            Spacer()
            
            // Menu button
            Button(action: {
                onMenu()
            }) {
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90)) // vertical dots
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.blue)
            }
        }
        .padding(.top, 40)
        .padding(.horizontal)
        .frame(height: 100)
        .background(Color.white.shadow(radius: 2))
    }
}

