//
//  ViewController.swift
//  MySiri
//
//  Created by ADIL RAMZAN on 26/08/2025.
//

import UIKit
import SwiftUI
import InstantSearchVoiceOverlay

class ViewController: UIViewController, VoiceOverlayDelegate {
    
    let voiceOverlay = VoiceOverlayController()
    @IBOutlet  var myButton: UIButton!
    @IBOutlet  var snoixBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        myButton.backgroundColor = .systemOrange
        myButton.setTitleColor(.white, for: .normal)
        
        snoixBtn.backgroundColor = .systemOrange
        snoixBtn.setTitleColor(.white, for: .normal)
    
        
    }
    
    
    @IBAction func snoixBtnTapped() {
//                // Create SwiftUI view
//                let swiftUIView = SnoixViewController()
//                // Wrap it in a hosting controller
//                let hostingController = UIHostingController(rootView: swiftUIView)
//        
//                // Push to navigation controller
//                //self.navigationController?.pushViewController(hostingController, animated: true)
//                self.present(hostingController, animated: true, completion: nil)
        
        // Create SwiftUI view
        let swiftUIView = SnoixViewController()
        
        // Wrap it in a hosting controller
        let hostingController = UIHostingController(rootView: swiftUIView)
        
        // Wrap the hosting controller inside UINavigationController
        let navController = UINavigationController(rootViewController: hostingController)
        
        // Present navigation controller full screen
        navController.modalPresentationStyle = .fullScreen
        self.present(navController, animated: true, completion: nil)

    }
    
    @IBAction func didTapBtn() {
        voiceOverlay.delegate = self
        voiceOverlay.settings.autoStart = false
        voiceOverlay.settings.autoStop = true
        voiceOverlay.settings.autoStopTimeout = 5
        
        voiceOverlay.start(on: self, textHandler: { text , final, _ in
            print("Recognized text: \(text)")
            if final {
                print("Final text: \(text)")
            }else{
                print("In Progress: \(text)")
            }
        }, errorHandler: { error in
            
        })
    }
    
    func recording(text: String?, final: Bool?, error: Error?) {
        
    }
    
}
