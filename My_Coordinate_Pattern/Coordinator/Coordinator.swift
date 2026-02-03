//
//  Coordinator.swift
//  My_Coordinate_Pattern
//
//  Created by thinkbiz on 2026/01/13.
//

import Foundation
import UIKit


protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
}


protocol ParentCoordinator : Coordinator {
    var childCoordinators: [ChildCoordinator] { get set }
    func configureRootVC()
    func removeChildCoordinator(child: ChildCoordinator)
    
}

protocol ChildCoordinator : Coordinator {
    var parentCoordinator: ParentCoordinator? { get set }
    func configurechildViewController()
    
}


class MainCoordinator : ParentCoordinator {
    
    var childCoordinators: [ChildCoordinator] = [ChildCoordinator]()
    var navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func configureRootVC() {
        let vcCoornidator = VCChildCoordinator(navigationController)
        childCoordinators.append(vcCoornidator)
        vcCoornidator.parentCoordinator = self
        vcCoornidator.configureRootVC()
    }
    
    func removeChildCoordinator(child: ChildCoordinator) {
        
        for (index,childCoordinate) in childCoordinators.enumerated() {
            if childCoordinate === child {
                childCoordinators.remove(at: index)
                break
            }
        }
    }
    
}

