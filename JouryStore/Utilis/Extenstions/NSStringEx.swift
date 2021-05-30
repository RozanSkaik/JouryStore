//
//  NSStringEx.swift
//  JouryStore
//
//  Created by Rozan Skaik on 2/7/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import Foundation
import UIKit

extension String{
    
    var image_: UIImage? {
        return UIImage.init(named: self)
    }
    
    var color_: UIColor {
        return UIColor.hexColor(hex: self)
    }
    var localize_ : String {
        return NSLocalizedString(self, comment: "")
    }
    
    func toDate(customFormat: String) -> NSDate? {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale.init(identifier: "en")
        dateFormatter.calendar = Calendar.init(identifier: .gregorian)
        dateFormatter.timeZone = TimeZone.init(identifier: "UTC")
        dateFormatter.dateFormat = customFormat
        return dateFormatter.date(from: self) as? NSDate
    }
    func getDate() -> NSDate? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        dateFormatter.timeZone = TimeZone.init(identifier: "GMT")
//        dateFormatter.locale = Locale.current
        return dateFormatter.date(from: self) as? NSDate // replace Date String
    }
}
