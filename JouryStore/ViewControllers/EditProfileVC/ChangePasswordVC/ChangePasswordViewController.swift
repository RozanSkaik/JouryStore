//
//  ChangePasswordViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 4/17/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class ChangePasswordViewController: UIViewController {
    
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtConfirmPassword: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        localized()
        fetchData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        (self.navigationController as? MainNavigationController)?.purpleBarStyle()
        
    }
    @IBAction func btnSave(_ sender: Any) {
    }
    
    @IBAction func btnCancel(_ sender: Any) {
    }
}
extension ChangePasswordViewController{
    func setupView(){
        
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
