//
//  MainTabBarController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/18/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func btnCart(_ sender: Any) {
        InitiateInstanceWithPush(vcClass: CartViewController())
    }

}
