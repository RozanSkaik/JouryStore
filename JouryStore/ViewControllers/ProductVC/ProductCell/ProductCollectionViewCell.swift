//
//  ProductCollectionViewCell.swift
//  JouryStore
//
//  Created by Rozan Skaik on 3/15/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class ProductCollectionViewCell: GeneralCollectionViewCell {

    @IBOutlet weak var imgProduct: UIImageView!
    @IBOutlet weak var lblProductName: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Initialization code
    }
    override func didselect(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath, forObject object: GeneralCollectionViewData) {
        InitiateInstanceWithPush(vcClass: ProductDetailsViewController())
    }
    @IBAction func btnFavorite(_ sender: Any) {
    }
    

}
