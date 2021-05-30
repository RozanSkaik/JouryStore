//
//  SearchViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 4/18/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class SearchViewController: UIViewController {

    @IBOutlet weak var txtSearch: UITextField!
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
        (self.navigationController as? MainNavigationController)?.grayBarStyle()
    }
    @IBAction func btnSearch(_ sender: Any) {
    }
    @IBAction func btnFilter(_ sender: Any) {
        InitiateInstanceWithPush(vcClass: FilterViewController())
    }
}
extension SearchViewController{
    func setupView(){
        tableView.registerNib(NibName: "SearchTableViewCell")
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
