//
//  GlobalConstants.swift
//  JouryStore
//
//  Created by Rozan Skaik on 2/7/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import Foundation
public let KDefaultImageName = "DefaultImage"

struct GlobalConstants {
    static let DataBaseName: String = "AppCoreData"
    static let APIUrl: String = "https://jourystore.herokuapp.com/api/jourystore"
    
    static let API_Base_Controller: String = APIUrl
    
    //Home Controller
    static let API_Home_Controller: String = API_Base_Controller + "/home"

    
    static let API_Param_PageNumber = "PageNumber"
    static let API_Param_pagesize = "PageSize"
    static let API_PageSize: Int = 30
}
