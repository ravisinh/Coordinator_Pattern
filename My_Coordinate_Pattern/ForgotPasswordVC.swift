//
//  ForgotPasswordVC.swift
//  My_Coordinate_Pattern
//
//  Created by thinkbiz on 2026/01/13.
//

import UIKit

class ForgotPasswordVC: UIViewController,CoordinatorBoard {

    weak var ForgotpassCoordinator : ForgotpasswordCoordinator?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    @IBAction func btn_Back(_ sender: UIButton) {
        self.ForgotpassCoordinator?.backToVC()
    }
    
}
