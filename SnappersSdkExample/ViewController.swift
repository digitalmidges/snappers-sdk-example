//
//  ViewController.swift
//  YnetSnappers
//
//  Created by Eitan on 26/03/2021.
//

import UIKit
import Snappers

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

     
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        SnappersSDK.present(from: self, animated: false)
    }
   
}

