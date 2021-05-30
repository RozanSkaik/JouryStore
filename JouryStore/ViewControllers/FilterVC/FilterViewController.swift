//
//  FilterViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 4/18/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class FilterViewController: UIViewController {

    @IBOutlet weak var switchBestOffer: UISwitch!
    @IBOutlet weak var switchPriceLowToHigh: UISwitch!
    @IBOutlet weak var switchPriceHighToLow: UISwitch!
    
    @IBOutlet weak var collectionView: GeneralCollectionView!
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
    @IBAction func btnClearAll(_ sender: Any) {
    }
    @IBAction func btnDone(_ sender: Any) {
    }
}
extension FilterViewController{
    func setupView(){
        collectionView.registerNib(NibName: "FilterCategoryCollectionViewCell")
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
