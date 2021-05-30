//
//  Response.swift
//  JouryStore
//
//  Created by Rozan Skaik on 2/7/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import Foundation
import SwiftyJSON

class Response{
    var success: Bool?
    var message: String?
    var errors: String?
    init(json: JSON) {
        self.success = json["status"]["success"].boolValue
        self.message = json["status"]["message"].stringValue
        self.errors = json["errors"].stringValue
    }
//    categories.removeAll()
//    for item in categoriesArray{
//        let obj = ConstantsCategory.init(fromJson: item)
//        categories.append(obj)
//    }
}
