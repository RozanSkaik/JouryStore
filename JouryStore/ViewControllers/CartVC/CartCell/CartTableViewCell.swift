//
//  CartTableViewCell.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/24/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class CartTableViewCell: GeneralTableViewCell {

    @IBOutlet weak var imgCart: UIImageView!
    
    @IBOutlet weak var lblCount: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var stackCounter: UIStackView!
    @IBOutlet weak var btnDelete: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func configerCell() {
        if let parent: OrderDetailsViewController = self.parentVC as? OrderDetailsViewController{
            stackCounter.isHidden = true
            btnDelete.isHidden = true
        }
    }
    @IBAction func btnDecrease(_ sender: Any) {
    }
    
    @IBAction func btnIncrease(_ sender: Any) {
    }
    @IBAction func btnDelete(_ sender: Any) {
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
