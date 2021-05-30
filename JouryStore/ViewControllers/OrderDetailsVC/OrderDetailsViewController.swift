//
//  OrderDetailsViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 5/28/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class OrderDetailsViewController: UIViewController {

    @IBOutlet weak var orderDetailsTableView: GeneralTableView!
    @IBOutlet weak var lblOrderNo: UILabel!
    @IBOutlet weak var lblOrderStatus: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblTotal: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        fetchData()
        localized()
    }

}
extension OrderDetailsViewController{
    func setupView(){
        orderDetailsTableView.registerNib(NibName: "CartTableViewCell")
    }
    func setupData(){
        
    }
    func fetchData(){
        
    }
    func localized(){
        
    }
}
