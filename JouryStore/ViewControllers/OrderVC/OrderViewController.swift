//
//  OrderViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/24/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class OrderViewController: UIViewController {

    @IBOutlet weak var orderTableView: GeneralTableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        localized()
        fetchData()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        (self.navigationController as? MainNavigationController)?.whiteBarStyle()
    }

}
extension OrderViewController{
    func setupView(){
        orderTableView.registerNib(NibName: "OrderTableViewCell")
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
