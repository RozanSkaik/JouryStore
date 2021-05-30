//
//  ProfileViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 4/2/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class ProfileViewController: UIViewController {
    enum PageType{
        case profile
        case editProfile
    }
    public var route:PageType = .profile
    
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblMobile: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    
    @IBOutlet weak var accountTableView: GeneralTableView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var cornerView: customMaskUIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        localized()
        setupData()
        fetchData()
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarController?.navigationItem.title = "ProfileViewController.title".localize_
        (self.tabBarController as? MainTabBarController)?.profileBarStyle()
        
    }
}

extension ProfileViewController{
    func setupView() {
        cornerView.roundCorners(roundshapeType: .lowerCorner, radius: 25)
        accountTableView.registerNib(NibName: "AccountTableViewCell")
    }
    func localized() {
        switch self.route{
            
        case .profile:
            lblTitle.text = "ProfileViewController.lblAccountSettings.text".localize_
        case .editProfile:
            lblTitle.text = "ProfileViewController.lblEditPersonalInfo.text".localize_
        }
    }
    func setupData() {
        switch self.route{
            
        case .profile:
            self.accountTableView.objects = Constants.AccountMenu.all.map({ (item) -> GeneralTableViewData in
                return GeneralTableViewData.init(reuseIdentifier:"AccountTableViewCell", object:item, rowHeight: nil);
            })
            self.accountTableView.reloadData();
            break
        case .editProfile:
            break
        }
        
    }
    func fetchData() {
        
    }
    
}
