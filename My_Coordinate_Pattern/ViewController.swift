//
//  ViewController.swift
//  My_Coordinate_Pattern
//
//  Created by thinkbiz on 2026/01/13.
//

import UIKit

class ViewController: UIViewController,CoordinatorBoard {

    weak var vcCoordinator : VCChildCoordinator?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


    @IBAction func btn_ForgotPass_Click(_ sender: UIButton) {
        self.vcCoordinator?.gotoForgotPassword()
    }
    
    @IBAction func btn_Login_Click(_ sender: UIButton) {
        
    }
    
}

