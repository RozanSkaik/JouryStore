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
    var code: Int?
//    var usersArray: Array<JSON> = []
//    var users: [User] = []
    var categoriesArray: Array<JSON> = []
    var categories: [TCategory] = []
//    var constantArray: Array<JSON> = []
//    var constants: [Category] = []
//    var accessToken: String?
//    var user: User?
//    var filesArray: Array<JSON> = []
//    var files: [Files] = []
//
    init(json: JSON) {
        self.success = json["status"]["success"].boolValue
        self.message = json["status"]["message"].stringValue
        self.errors = json["errors"].stringValue
        self.code = json["status"]["code"].intValue
//        self.usersArray = json["user"].arrayValue
        self.categoriesArray = json["category"].arrayValue
//        self.constantArray = json["constants"].arrayValue
//        self.filesArray = json["files"].arrayValue

        //users.removeAll()
//        for item in usersArray{
//            self.user = User.init(fromJson: item)
//            self.accessToken = self.user?.sAccessToken
//            UserDefaults.standard.set(self.user?.sAccessToken, forKey: "accessToken")
//            if let user = self.user{
//                users.append(user)
//            }
//        }
//
        categories.removeAll()
        for item in categoriesArray{
            let obj = TCategory.init(fromJson: item)
            categories.append(obj)
        }
    }

//        files.removeAll()
//        for item in filesArray{
//            let obj = Files.init(fromJson: item)
//            files.append(obj)
//        }
//
//        constants.removeAll()
//        for item in constantArray{
//            let obj = Category.init(fromJson: item)
//            let constant = Constant.mr_createEntity()
//            constant?.pk_i_id = Int16(obj.pkIId ?? 0)
//            constant?.s_key = obj.sKey
//            constant?.s_value = obj.sValue
//            constant?.s_image = obj.sImage
//            constant?.i_file_count = Int16(obj.iFilesCount ?? 0)
//            constant?.fk_i_parent_id = Int16(obj.fkIParentId ?? 0)
//            constant?.s_extra_1 = obj.sExtra1
//            NSManagedObjectContext.mr_default().mr_saveToPersistentStoreAndWait()
//            constants.append(obj)
//
//        }
//    }

}


