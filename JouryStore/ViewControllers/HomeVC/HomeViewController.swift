//
//  HomeViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/15/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit
import FSPagerView
//import Kingfisher

class HomeViewController: UIViewController {
    
    @IBOutlet weak var collectionView: GeneralCollectionView!
    @IBOutlet weak var sellerCollectionView: GeneralCollectionView!
    @IBOutlet weak var pagerView: FSPagerView!
    @IBOutlet weak var pagerControl: FSPageControl!
    
    var imagesName: [String] = ["img_test_slider","img_test_slider","img_test_slider"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        localized()
        fetchData()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarController?.navigationItem.title = "NavigationController.lblTitle.text".localize_
        (self.tabBarController as? MainTabBarController)?.mainBarStyle()
        
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let collectionViewCellWidth = 300
        let collectionViewCellHeight = 190
        collectionView.cellSize(CGSize(width: collectionViewCellWidth, height: collectionViewCellHeight))
        collectionView.collectionViewLayout.invalidateLayout()
    }
    @IBAction func btnSeeAllCategories(_ sender: Any) {
        self.tabBarController?.selectedIndex = 1
    }
    
    @IBAction func btnOffer(_ sender: Any) {
        InitiateInstanceWithPush(vcClass:
            TopOfferViewController())
    }
}

extension HomeViewController{
    func setupView(){
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        pagerView.setupPager(pageControl: self.pagerControl, imagesName: self.imagesName)
        pagerView.delegate = self
        pagerView.dataSource = self
        collectionView.registerNib(NibName: "CategoryCollectionViewCell")
        sellerCollectionView.registerNib(NibName: "OfferCollectionViewCell")
    }
    func setupData(){
        
    }
    func localized(){
        
    }
    func fetchData(){
        let request = HomeRequest(.home)
        self.collectionView.withIdentifier(identifier: "CategoryCollectionViewCell").withRequest(request: request).parsingObjectFunc { (obj) -> [Any] in
            return obj.categories
        }.buildRequest()
    }
    
}
extension HomeViewController: FSPagerViewDelegate , FSPagerViewDataSource{
    func numberOfItems(in pagerView: FSPagerView) -> Int {
        return self.imagesName.count
    }
    
    func pagerView(_ pagerView: FSPagerView, cellForItemAt index: Int) -> FSPagerViewCell {
        let cell = pagerView.dequeueReusableCell(withReuseIdentifier: "cell", at: index)
        cell.imageView?.image = self.imagesName[index].image_
        cell.imageView?.contentMode = .scaleAspectFill
        cell.imageView?.clipsToBounds = true
        return cell
    }
    func pagerViewDidEndScrollAnimation(_ pagerView: FSPagerView) {
        self.pagerControl.currentPage = pagerView.currentIndex
    }
}
