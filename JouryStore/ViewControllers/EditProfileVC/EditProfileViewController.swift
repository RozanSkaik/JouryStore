//
//  EditProfileViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 4/17/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class EditProfileViewController: UIViewController {

    @IBOutlet weak var imgProfile: roundedImage!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtMobile: UITextField!
    @IBOutlet weak var txtAddress: UITextField!
    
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
    
    @IBAction func btnChangePassword(_ sender: Any) {
        InitiateInstanceWithPush(vcClass: ChangePasswordViewController())
    }
    @IBAction func btnEditProfileImg(_ sender: Any) {
    }
    
    @IBAction func btnSave(_ sender: Any) {
    }
}
extension EditProfileViewController{
    func setupView(){
        
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
