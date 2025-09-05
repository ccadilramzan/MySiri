//
//  SnoixViewController.swift
//  MySiri
//
//  Created by ADIL RAMZAN on 05/09/2025.
//

import SwiftUI
import UIKit
import Foundation


struct SnoixViewController: SwiftUI.View {
    @Environment(\.presentationMode) var presentationMode
    @State private var showLanguageDialog = false
    
    var body: some SwiftUI.View {
        VStack(spacing: 0) {
            // Top bar
            CustomTopBar(
                title: "Snoix View",
                onBack: {
                    // dismiss the screen
                    presentationMode.wrappedValue.dismiss()
                },
                onMenu: {
                    // show dialog
                    showLanguageDialog = true
                }
            )
            
            Spacer()
            
            Text("Welcome to the Next View!")
                .font(.title)
                .padding()
            
            Spacer()
        }
        .edgesIgnoringSafeArea(.top)
        .alert(isPresented: $showLanguageDialog) {
            Alert(
                title: Text("Select Language"),
                message: Text("Choose your preferred language"),
                primaryButton: .default(Text("English")) {
                    print("English selected")
                },
                secondaryButton: .default(Text("Urdu")) {
                    print("Urdu selected")
                }
            )
        }
    }
}

#Preview {
    SnoixViewController()
}

