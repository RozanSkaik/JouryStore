//
//  OfferCollectionViewCell.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/16/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class OfferCollectionViewCell: GeneralCollectionViewCell {

    @IBOutlet weak var imgOffer: UIImageView!
    
    @IBOutlet weak var lblOfferName: UILabel!
    
    @IBOutlet weak var lblOldPrice: UILabel!
    
    @IBOutlet weak var lblOfferPrice: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    @IBAction func brnFavorite(_ sender: Any) {
    }
}
