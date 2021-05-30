//
//  ProductViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/24/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class ProductViewController: UIViewController {

    @IBOutlet weak var productCollectionView: GeneralCollectionView!
    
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
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let collectionViewCellWidth = (productCollectionView.width / 3) + 30
        let collectionViewCellHeight =  collectionViewCellWidth + 50
        productCollectionView.cellSize(CGSize(width: collectionViewCellWidth, height: collectionViewCellHeight))
        productCollectionView.collectionViewLayout.invalidateLayout()
    }
}
extension ProductViewController{
    func setupView(){
        productCollectionView.registerNib(NibName: "ProductCollectionViewCell")
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        
    }
}
