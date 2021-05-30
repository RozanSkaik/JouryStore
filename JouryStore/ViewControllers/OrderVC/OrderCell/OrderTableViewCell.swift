//
//  OrderTableViewCell.swift
//  JouryStore
//
//  Created by Rozan Skaik on 5/26/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import UIKit

class OrderTableViewCell: GeneralTableViewCell {

    @IBOutlet weak var lblOrderNo: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblNoOfItems: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    override func didselect(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath, forObject object: GeneralTableViewData) {
        InitiateInstanceWithPush(vcClass: OrderDetailsViewController())
    }
}
