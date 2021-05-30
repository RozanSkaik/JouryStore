//
//  MainNavigationViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 2/17/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit
import UINavigationBar_Addition

class MainNavigationController: UINavigationController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setRootNavigationController();
        setupCustomBackButton();
    }

}
extension MainNavigationController {
    func
    setRootNavigationController()  {
        AppDelegate.sharedInstance.rootNavigationController = self
    }
    func setupCustomBackButton() {
        
        if #available(iOS 13.0, *) {
            let navBarAppearance = UINavigationBarAppearance()
            navBarAppearance.configureWithOpaqueBackground()
            self.navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
            self.navigationController?.navigationBar.shadowImage = UIImage()
            self.navigationController?.navigationBar.isTranslucent = true
            self.navigationController?.view.backgroundColor = .clear
//            navBarAppearance.titleTextAttributes = [.foregroundColor: "#512C62".color_]
//            navBarAppearance.largeTitleTextAttributes = [.foregroundColor: "#512C62".color_]
//            navBarAppearance.backgroundColor = #colorLiteral(red: 0.9725490196, green: 0.9725490196, blue: 0.9725490196, alpha: 0.8151683539)
//            navigationBar.standardAppearance = navBarAppearance
//            navigationBar.scrollEdgeAppearance = navBarAppearance
            
        }
        let BarButtonItemAppearance = UIBarButtonItem.appearance()
        BarButtonItemAppearance.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .normal)

        let navigationBarAppearance = UINavigationBar.appearance()
        let backButtonImage = "ic_back".image_

        if #available(iOS 13.0, *) {
            
            let fancyAppearance = UINavigationBarAppearance()
            fancyAppearance.configureWithDefaultBackground()
            fancyAppearance.setBackIndicatorImage(backButtonImage, transitionMaskImage: backButtonImage)
            
            let lineAppearance = UINavigationBarAppearance()
            lineAppearance.configureWithDefaultBackground()
            lineAppearance.setBackIndicatorImage(backButtonImage, transitionMaskImage: backButtonImage)

//            navigationBarAppearance.scrollEdgeAppearance = fancyAppearance
//            navigationBarAppearance.compactAppearance = lineAppearance
//            navigationBarAppearance.standardAppearance = lineAppearance
        } else {
            navigationBarAppearance.backIndicatorImage = backButtonImage
            navigationBarAppearance.backIndicatorTransitionMaskImage = backButtonImage
        }
    }
}
