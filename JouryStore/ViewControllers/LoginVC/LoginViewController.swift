//
//  LoginViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 2/17/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        localized()
        fetchData()
    }
    
    @IBAction func btnLogin(_ sender: Any) {
        UserProfile.sharedInstance.accessToken = "edededde"
        AppDelegate.sharedInstance.route()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: true)
    }
    @IBAction func btnSignUp(_ sender: Any) {
        InitiateInstanceWithPush(vcClass: SignUpViewController())
    }
    @IBAction func btnForgetPassword(_ sender: Any) {
        InitiateInstanceWithPush(vcClass: ForgetPasswordViewController())
    }
}
extension LoginViewController{
    func setupView(){
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
//        let request = LoginRequset(.login)
//        request.email = txtEmail.text
//        request.password = txtPassword.text
//
//        RequestBuilder.requestWithSuccessfullRespnose(request: request, showLoader: true, showErrorMessage: true) { (obj) in
//            let vc = self.storyboard?.instantiateViewController(withIdentifier: "CustomTabBarController") as! CustomTabBarController
//            AppDelegate.shared.rootNavigationViewController.setViewControllers([vc], animated: true)
//            UserProfile.shared.accessToken = obj.user?.accessToken ?? ""
//            UserProfile.shared.profile = obj.user
//        }
    }
}
