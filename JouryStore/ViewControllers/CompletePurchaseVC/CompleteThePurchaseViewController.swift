//
//  CompleteThePurchaseViewController.swift
//  JouryStore
//
//  Created by Rozan Skaik on 5/20/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class CompleteThePurchaseViewController: UIViewController {

    @IBOutlet weak var segmentRecieveType: UISegmentedControl!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var txtMobile: UITextField!
    @IBOutlet weak var txtAddress: UITextField!
    @IBOutlet weak var stackAddress: UIStackView!
    @IBOutlet weak var lblShippingPrice: UILabel!
    @IBOutlet weak var lblTotal: UILabel!
    @IBOutlet weak var stackPlaceForRecieve: UIStackView!
    @IBOutlet weak var stackShippingPrice: UIStackView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupData()
        fetchData()
        localized()
    }
    @IBAction func segmentRecieve(_ segment: UISegmentedControl) {
      if segment.selectedSegmentIndex == 0{
        stackPlaceForRecieve.isHidden = true
        stackAddress.isHidden = false
        stackShippingPrice.isHidden = false
        //  self.fetchData(paid: 1)
      }else{
        stackPlaceForRecieve.isHidden = false
        stackAddress.isHidden = true
        stackShippingPrice.isHidden = true
       //  self.fetchData(paid: 0)
      }
    }
    @IBAction func btnDate(_ sender: UIButton) {
        self.datePickerAlert(buttonTitle: sender, currentDateSelected: NSDate() as Date) { (Date) in
            
        }
    }
    @IBAction func btnTime(_ sender: UIButton) {
        self.timePickerAlert(buttonTitle: sender, currentDateSelected: NSDate() as Date) { (Date) in
            
        }
    }
    
    @IBAction func btnConfirm(_ sender: Any) {
        InitiateInstanceWithPush(vcClass: OrderViewController())
    }
}
extension CompleteThePurchaseViewController{
    func setupView(){
        segmentRecieveType.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)], for: UIControl.State.selected)
        segmentRecieveType.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: #colorLiteral(red: 0.3560000062, green: 0.1560000032, blue: 0.3899999857, alpha: 1)], for: UIControl.State.normal)
        segmentRecieveType.setTitle("CompleteThePurchaseViewController.segmentDelivery.text".localize_, forSegmentAt: 0)
        segmentRecieveType.setTitle("CompleteThePurchaseViewController.segmentStore.text".localize_, forSegmentAt: 1)
    }
    func setupData(){
        
    }
    func fetchData(){
        
    }
    func localized(){
        
    }
}
