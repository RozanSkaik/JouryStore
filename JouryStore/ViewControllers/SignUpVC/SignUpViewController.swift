//
//  SignUpViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/2/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class SignUpViewController: UIViewController {

    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPhone: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        localized()
        fetchData()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        (self.navigationController as? MainNavigationController)?.whiteBarStyle()
        self.navigationController?.navigationBar.prefersLargeTitles = false
    }
    @IBAction func btnSignUp(_ sender: Any) {
    }
    
    @IBAction func btnLogin(_ sender: Any) {
    }
}
extension SignUpViewController{
    func setupView(){
        
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
