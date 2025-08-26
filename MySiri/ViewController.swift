//
//  ViewController.swift
//  MySiri
//
//  Created by ADIL RAMZAN on 26/08/2025.
//

import UIKit
import InstantSearchVoiceOverlay

class ViewController: UIViewController, VoiceOverlayDelegate {
    
    let voiceOverlay = VoiceOverlayController()
    @IBOutlet  var myButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        myButton.backgroundColor = .systemOrange
        myButton.setTitleColor(.white, for: .normal)
        
        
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

