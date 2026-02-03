//
//  ViewControllerChildCoordinator.swift
//  My_Coordinate_Pattern
//
//  Created by thinkbiz on 2026/01/13.
//

import Foundation
import UIKit

class VCChildCoordinator : ChildCoordinator {
    
    
    weak var parentCoordinator: ParentCoordinator?
    var navigationController: UINavigationController

    init(_ navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func configurechildViewController() {
        
    }
    
    func configureRootVC() {
        let VC = ViewController.instantiateFromStoryBoard()
        VC.vcCoordinator = self
        self.navigationController.pushViewController(VC, animated: true)
    }
    
    func gotoForgotPassword() {
        let ForgotpasswordCoordinator = ForgotpasswordCoordinator(navigationController)
        parentCoordinator?.childCoordinators.append(ForgotpasswordCoordinator)
       // parentCoordinator?.removeChildCoordinator(child: self)
        ForgotpasswordCoordinator.configurechildViewController()
    }
}
