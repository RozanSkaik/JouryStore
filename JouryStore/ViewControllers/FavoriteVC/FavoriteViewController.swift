//
//  FavoriteViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/18/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class FavoriteViewController: UIViewController {
    
    @IBOutlet weak var tableView: GeneralTableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        localized()
        fetchData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarController?.navigationItem.title = "FavoriteViewController.title".localize_
        (self.tabBarController as? MainTabBarController)?.mainBarStyle()
//        (self.navigationController as? MainNavigationController)?.whiteBarStyle()
    }
    
}
extension FavoriteViewController{
    func setupView(){
        tableView.registerNib(NibName: "FavoriteTableViewCell")
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
