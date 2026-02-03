//
//  CoordinatorBoard.swift
//  My_Coordinate_Pattern
//
//  Created by thinkbiz on 2026/01/13.
//

import Foundation
import UIKit

protocol CoordinatorBoard : UIViewController {
    
    static func instantiateFromStoryBoard() -> Self
    
}

extension CoordinatorBoard {
    static func instantiateFromStoryBoard() -> Self {
    
        let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
        let id = String(describing: self)
        return storyboard.instantiateViewController(withIdentifier: id) as! Self}
}
