//
//  GetSheetsModel.swift
//  AlphaTubApp
//
//  Created by OSX on 21/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import ObjectMapper
import Foundation

class GetSheetsModel :  Mappable{
    
    var data : SheetData?
    var message : String?
    var statusCode : Int?
    
    required init?(map: Map){}
    
    func mapping(map: Map)
    {
        data <- map["data"]
        message <- map["message"]
        statusCode <- map["statusCode"]
        
    }
}

class SheetData : Mappable{
    var count : Int?
    var list : [SheetListData]?
    
    required init?(map: Map){}
    
    func mapping(map: Map)
    {
        count <- map["count"]
        list <- map["list"]
        
    }
}

class SheetListData : Mappable{
    var id : String?
    var data : [DetailData]?
    var desc : String?
    var image : ProfilePic?
    var itemName : String?
    var purchasetype : Int?
    var playedCount : Int?
    
    
    required init?(map: Map){
        
    }
    func mapping(map: Map)
    {
        id <- map["_id"]
        data <- map["data"]
        desc <- map["desc"]
        image <- map["image"]
        itemName <- map["itemName"]
        purchasetype <- map["purchaseType"]
        playedCount <- map["playedCount"]
        
    }
}

class DetailData : Mappable{
    var id : String?
    var alphabetImage : String?
    var alphabetName : String?
    var alphabetWord : String?
    
    required init?(map: Map){
        
    }
    func mapping(map: Map)
    {
        id <- map["_id"]
        alphabetImage <- map["alphabetImage"]
        alphabetName <- map["alphabetName"]
        alphabetWord <- map["alphabetWord"]

        
    }
}

