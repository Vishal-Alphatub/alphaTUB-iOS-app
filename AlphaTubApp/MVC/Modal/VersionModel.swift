//
//  VersionModel.swift
//  AlphaTubApp
//
//  Created by OSX on 09/01/18.
//  Copyright © 2018 OSX. All rights reserved.
//

import Foundation
import ObjectMapper


class VersionModel: Mappable{
    var message: String?
    var data: VersioningData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class VersioningData: Mappable{
    var _id: String?
    var latestIOSVersion : Double?
    var criticalIOSVersion : Double?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        _id <- map["_id"]
        latestIOSVersion <- map["currentVersion"]
        criticalIOSVersion <- map["currentCriticalVersion"]
    }
}


