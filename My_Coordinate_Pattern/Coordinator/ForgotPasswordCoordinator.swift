//
//  ForgotPasswordCoordinator.swift
//  My_Coordinate_Pattern
//
//  Created by thinkbiz on 2026/01/13.
//

import Foundation
import UIKit

class ForgotpasswordCoordinator : ChildCoordinator {
    
    weak var parentCoordinator: ParentCoordinator?
    var navigationController: UINavigationController
    
    init(_ navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func configurechildViewController() {
        let forgotVC = ForgotPasswordVC.instantiateFromStoryBoard()
        forgotVC.ForgotpassCoordinator = self
        self.navigationController.pushViewController(forgotVC, animated: true)
    }
    
    func backToVC() {
        self.navigationController.popViewController(animated: true)
        parentCoordinator?.removeChildCoordinator(child: self)
        
    }
    

}

