//
//  UserProfile.swift
//  JouryStore
//
//  Created by Rozan Skaik on 2/8/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import Foundation
import UIKit
//import MagicalRecord
//import LGSideMenuController

enum ViewControllersOfSideMenu: NSString {
       case FilterOfExaminationFormViewController
       var vc: UIViewController?{
           return UIStoryboard.main.instantiateViewController(withIdentifier: self.rawValue as String)
       }
}

class UserProfile: NSObject {
    static let sharedInstance = UserProfile()

    var mobileNumber: String? {
        get {
            return UserDefaults.standard.value(forKey: "mobileNumber") as? String
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "mobileNumber")
            UserDefaults.standard.synchronize()
        }
    }

    var firstOpen: Bool? {
        get {
            return UserDefaults.standard.value(forKey: "isFirstOpen") as? Bool
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "isFirstOpen")
            UserDefaults.standard.synchronize()
        }
    }
    
    func isUserLogin() -> Bool {
        return true
            //Auth.auth().currentUser != nil
    }
    func isFirstOpen() -> Bool {
        return firstOpen != nil
    }
    
    var currentUserID: NSNumber? {
        get {
            return UserDefaults.standard.value(forKey: "currentUserID") as? NSNumber
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "currentUserID")
            UserDefaults.standard.synchronize()
        }
    }
    var rateCount: NSNumber? {
        get {
            return UserDefaults.standard.value(forKey: "rateCount") as? NSNumber
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "rateCount")
            UserDefaults.standard.synchronize()
        }
    }
    var accessToken: String? {
         get {
             return UserDefaults.standard.value(forKey: "s_access_token") as? String
         }
         set {
             UserDefaults.standard.setValue(newValue, forKey: "s_access_token")
             UserDefaults.standard.synchronize()
//             BaseModel.sharedInstance.updateHeadrs()
         }
     }
    
//    var currentUser: TUser? {
//        return TUser.mr_findFirst(with: NSPredicate(format: "pk_i_id = %@", (self.currentUserID?.stringValue ?? "" )))
//    }
//
//    func openMenuBaseedOnLang(_ viewController: ViewControllersOfSideMenu) -> Void {
//        let sideMenuController = AppDelegate.sharedInstance.sideMenuController
//        if isRTL() {
//            sideMenuController?.leftViewController = viewController.vc
//            sideMenuController?.toggleLeftViewAnimated()
//            return
//        }
//        sideMenuController?.rightViewController = viewController.vc
//        sideMenuController?.toggleRightViewAnimated()
//    }
//    func checkIfUserLogin(alert:Bool) -> Bool {
//        if alert && self.currentUserID == nil {
//            let alertController = UIAlertController(title: "Attention".localize_, message:"LoginIsRequired".localize_, preferredStyle:.alert)
//            alertController.addAction(UIAlertAction(title: "Login".localize_, style:.default, handler: { (action) in
//                let vc = AppDelegate.sharedInstance.rootNavigationController?.storyboard?.instantiateViewController(withIdentifier:"LoginViewController")
//                AppDelegate.sharedInstance.rootNavigationController?.present(vc!, animated: true, completion: nil)
//            }))
//            alertController.addAction(UIAlertAction(title: "Cancel".localize_, style:.cancel, handler: { (action) in
//
//            }))
//            AppDelegate.sharedInstance.rootNavigationController?.present(alertController, animated: true, completion: nil)
//        }
//        return self.currentUserID != nil
//    }
    func selectedLang() -> String {
        let langs = UserDefaults.standard.value(forKey: "AppleLanguages") as? Array<String>
        return (langs?.first)!
    }
//
    func isRTL() -> Bool {
        let langs = UserDefaults.standard.value(forKey: "AppleLanguages") as? Array<String>
        return (langs?.first?.hasPrefix("ar"))! ? true : false
    }
//
//    func getCurrentMenu() -> NLSideMenuViewController! {
//        if let menuRight = applicationDelegate.rootNavigationController?.menuContainerViewController.rightMenuViewController as? NLSideMenuViewController{
//            return menuRight
//        }else if let menuLeft = applicationDelegate.rootNavigationController?.menuContainerViewController.leftMenuViewController as? NLSideMenuViewController{
//            return menuLeft
//        }
//        return NLSideMenuViewController.sharedInstance
//    }
}
