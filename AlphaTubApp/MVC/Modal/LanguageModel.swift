//
//  LanguageModel.swift
//  AlphaTubApp
//
//  Created by OSX on 19/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import Foundation
import ObjectMapper

class LanguageModel: Mappable{
    var message: String?
    var data: LanguageData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class LanguageData: Mappable {
    var count: Int?
    var lists: [ListData]?
    var list : [ListData]?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        count <- map["count"]
        lists <- map["lists"]
        list <- map["list"]

    }
}





class ListData: Mappable {
    var id: String?
    var langName: String?
    var size : String?
    var length : Int?
    var breadth : Int?
    var desc : String?
    var designerImage : ProfilePic?
    var isBlocked : Bool?
    var isCompleteToShow : Bool?
    var languageId : LanguageId?
    var language : LanguageId?

    var sizeId : SizeId?
    var templateData : [TemplateData]?
    var data : [TemplateData]?

    var purchasetype : Int?
    var itemName : String?
    var image : ProfilePic?
    var playedCount : Int?

    

    
    required init?(map: Map){
    }
    func mapping(map: Map){
        id <- map["_id"]
        langName <- map["languageName"]
        size <- map["size"]
        length <- map["length"]
        breadth <- map["breadth"]
        desc <- map["desc"]
        designerImage <- map["designerImage"]
        isBlocked <- map["isBlocked"]
        isCompleteToShow <- map["isCompleteToShow"]
        languageId <- map["languageId"]
        language <- map["language"]

        sizeId <- map["sizeId"]
        templateData <- map["templateData"]
        purchasetype <- map["purchaseType"]
        itemName <- map["itemName"]
        image <- map["image"]
        data <- map["data"]
        playedCount <- map["playedCount"]

    }
}

class TemplateData :  Mappable{
    
    var id : String?
    var alphabet : String?
    var height : Int?
    var image : String?
    var stencilImage : String?
    var width : Int?
    var word : String?
    var xCoordinate : Int?
    var yCoordinate : Int?
    var img : UIImage?
    var alphabetPlaceholder : String?
    var isEdit  : Bool?
    
    
    
    required init?(map: Map){
    }
    required init?(){
    }
    func mapping(map: Map){
        id <- map["_id"]
        alphabet <- map["alphabetName"]
        height <- map["height"]
        image <- map["alphabetImage"]
        stencilImage <- map["stencilImage"]
        width <- map["width"]
        word <- map["alphabetWord"]
        xCoordinate <- map["xCoordinate"]
        yCoordinate <- map["yCoordinate"]
        img <- map["img"]
        isEdit <- map["noparam"]
        alphabetPlaceholder <- map["alphabetPlaceholder"]
        
    }
}
class SizeId :  Mappable{
    
    var id : String?
    var size : String?
    var breadth : Int?
    var length : Int?
    
    
    required init?(map: Map){
    }
    
    func mapping(map: Map){
        id <- map["_id"]
        size <- map["size"]
        length <- map["length"]
        breadth <- map["breadth"]
        
    }
}

class LanguageId :  Mappable{
    
    var id : String?
    var languageName : String?
    var langCode : String?
    
    required init?(map: Map){
    }
    
    
    func mapping(map: Map){
        id <- map["_id"]
        languageName <- map["languageName"]
        langCode <- map["codeIOS"]
        
    }
}


/*
 {
 "message" : "Success",
 "data" : {
 "count" : 2,
 "list" : [
 {
 "_id" : "5a4200e07274225b0a538ba7",
 "language" : "5a30db1c694c070f7b1b8b0f",
 "purchaseType" : 0,
 "desc" : "",
 "sizeId" : "5a2fc7d806367805187828cc",
 "data" : [
 {
 "_id" : "5a4200e07274225b0a538bc1",
 "yCoordinate" : 41,
 "xCoordinate" : 768,
 "width" : 730,
 "height" : 844,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6819632250814.png",
 "alphabetWord" : "A",
 "alphabetName" : "A",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6912399039463.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bc0",
 "yCoordinate" : 38,
 "xCoordinate" : 1550,
 "width" : 618,
 "height" : 850,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_556606079442.png",
 "alphabetWord" : "B",
 "alphabetName" : "B",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_578356926200.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bbf",
 "yCoordinate" : 43,
 "xCoordinate" : 1904,
 "width" : 692,
 "height" : 840,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_69339679060.png",
 "alphabetWord" : "C",
 "alphabetName" : "C",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_94392617623.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bbe",
 "yCoordinate" : 38,
 "xCoordinate" : 2916,
 "width" : 676,
 "height" : 850,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_702320371117.png",
 "alphabetWord" : "D",
 "alphabetName" : "D",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_726672853180.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bbd",
 "yCoordinate" : 43,
 "xCoordinate" : 3631,
 "width" : 584,
 "height" : 840,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3505171540055.png",
 "alphabetWord" : "E",
 "alphabetName" : "E",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3535702873583.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bbc",
 "yCoordinate" : 53,
 "xCoordinate" : 4301,
 "width" : 598,
 "height" : 820,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3678601111938.png",
 "alphabetWord" : "F",
 "alphabetName" : "F",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3746391503484.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bbb",
 "yCoordinate" : 911,
 "xCoordinate" : 68,
 "width" : 742,
 "height" : 830,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5421206616054.png",
 "alphabetWord" : "G",
 "alphabetName" : "G",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5444031319064.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bba",
 "yCoordinate" : 896,
 "xCoordinate" : 883,
 "width" : 622,
 "height" : 860,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7265238416126.png",
 "alphabetWord" : "H",
 "alphabetName" : "H",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7284513699698.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb9",
 "yCoordinate" : 910,
 "xCoordinate" : 1585,
 "width" : 636,
 "height" : 832,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5906245333310.png",
 "alphabetWord" : "I",
 "alphabetName" : "I",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5953900190755.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb8",
 "yCoordinate" : 914,
 "xCoordinate" : 2264,
 "width" : 530,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_1345106027078.png",
 "alphabetWord" : "J",
 "alphabetName" : "J",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_1367572118531.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb7",
 "yCoordinate" : 914,
 "xCoordinate" : 2876,
 "width" : 608,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5429965916682.png",
 "alphabetWord" : "K",
 "alphabetName" : "K",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5449590400086.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb6",
 "yCoordinate" : 914,
 "xCoordinate" : 3578,
 "width" : 516,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7732237562545.png",
 "alphabetWord" : "L",
 "alphabetName" : "L",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7756760341103.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb5",
 "yCoordinate" : 897,
 "xCoordinate" : 4122,
 "width" : 800,
 "height" : 858,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7195817362429.png",
 "alphabetWord" : "M",
 "alphabetName" : "M",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7224691713350.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb4",
 "yCoordinate" : 1777,
 "xCoordinate" : 70,
 "width" : 652,
 "height" : 818,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2322417335360.png",
 "alphabetWord" : "N",
 "alphabetName" : "N",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2356158755935.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb3",
 "yCoordinate" : 1768,
 "xCoordinate" : 1794,
 "width" : 782,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6865319895532.png",
 "alphabetWord" : "O",
 "alphabetName" : "O",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6888162660303.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb2",
 "yCoordinate" : 1768,
 "xCoordinate" : 860,
 "width" : 594,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2858625785638.png",
 "alphabetWord" : "P",
 "alphabetName" : "P",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2881320117278.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb1",
 "yCoordinate" : 1771,
 "xCoordinate" : 1483,
 "width" : 802,
 
 "height" : 803,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4852094909220.png",
 "alphabetWord" : "Q",
 "alphabetName" : "Q",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4894730101723.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bb0",
 "yCoordinate" : 1771,
 "xCoordinate" : 3059,
 "width" : 590,
 "height" : 830,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7505186919893.png",
 "alphabetWord" : "R",
 "alphabetName" : "R",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7539470899233.png"
 },
 {
 "_id" : "5a4200e07274225b0a538baf",
 "yCoordinate" : 1769,
 "xCoordinate" : 3692,
 "width" : 582,
 "height" : 834,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4224527549791.png",
 "alphabetWord" : "S",
 "alphabetName" : "S",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4248543536032.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bae",
 "yCoordinate" : 1774,
 "xCoordinate" : 4279,
 "width" : 600,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6057693975158.png",
 "alphabetWord" : "T",
 "alphabetName" : "T",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6082238639856.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bad",
 "yCoordinate" : 2622,
 "xCoordinate" : 74,
 "width" : 636,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6852692476200.png",
 "alphabetWord" : "U",
 "alphabetName" : "U",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6878164864905.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bac",
 "yCoordinate" : 2608,
 "xCoordinate" : 856,
 "width" : 746,
 "height" : 864,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9656039857781.png",
 "alphabetWord" : "V",
 "alphabetName" : "V",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9671546763777.png"
 },
 {
 "_id" : "5a4200e07274225b0a538bab",
 "yCoordinate" : 2626,
 "xCoordinate" : 1660,
 "width" : 986,
 "height" : 828,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9811777009394.png",
 "alphabetWord" : "W",
 "alphabetName" : "W",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9837296722874.png"
 },
 {
 "_id" : "5a4200e07274225b0a538baa",
 "yCoordinate" : 2622,
 "xCoordinate" : 2703,
 "width" : 664,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_867150711964.png",
 "alphabetWord" : "X",
 "alphabetName" : "X",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_886864860985.png"
 },
 {
 "_id" : "5a4200e07274225b0a538ba9",
 "yCoordinate" : 2625,
 "xCoordinate" : 3453,
 "width" : 660,
 "height" : 830,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3738813985931.png",
 "alphabetWord" : "Y",
 "alphabetName" : "Y",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3756965782169.png"
 },
 {
 "_id" : "5a4200e07274225b0a538ba8",
 "yCoordinate" : 2628,
 "xCoordinate" : 4182,
 "width" : 622,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2854929524674.png",
 "alphabetWord" : "Z",
 "alphabetName" : "Z",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2886425328489.png"
 }
 ],
 "itemName" : "First",
 "image" : {
 "thumbnail" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/picInApps\/profilePicture\/Profile_pic_rtgqe4.jpeg",
 "original" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/picInApps\/profilePicture\/Profile_pic_rtgqe4.jpeg"
 }
 },
 {
 "_id" : "5a4201d17274225b0a538bc2",
 "language" : "5a30db1c694c070f7b1b8b0f",
 "purchaseType" : 0,
 "desc" : "",
 "sizeId" : "5a2fc7d806367805187828cc",
 "data" : [
 {
 "_id" : "5a4201d17274225b0a538bdc",
 "yCoordinate" : 41,
 "xCoordinate" : 768,
 "width" : 730,
 "height" : 844,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/picInApps\/profilePicture\/Profile_pic_lTYmeZ.jpeg",
 "alphabetWord" : "A",
 "alphabetName" : "A",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6912399039463.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bdb",
 "yCoordinate" : 38,
 "xCoordinate" : 1550,
 "width" : 618,
 "height" : 850,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_556606079442.png",
 "alphabetWord" : "B",
 "alphabetName" : "B",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_578356926200.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bda",
 "yCoordinate" : 43,
 "xCoordinate" : 1904,
 "width" : 692,
 "height" : 840,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_69339679060.png",
 "alphabetWord" : "C",
 "alphabetName" : "C",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_94392617623.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd9",
 "yCoordinate" : 38,
 "xCoordinate" : 2916,
 "width" : 676,
 "height" : 850,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_702320371117.png",
 "alphabetWord" : "D",
 "alphabetName" : "D",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_726672853180.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd8",
 "yCoordinate" : 43,
 "xCoordinate" : 3631,
 "width" : 584,
 "height" : 840,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3505171540055.png",
 "alphabetWord" : "E",
 "alphabetName" : "E",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3535702873583.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd7",
 "yCoordinate" : 53,
 "xCoordinate" : 4301,
 "width" : 598,
 "height" : 820,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3678601111938.png",
 "alphabetWord" : "F",
 "alphabetName" : "F",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3746391503484.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd6",
 "yCoordinate" : 911,
 "xCoordinate" : 68,
 "width" : 742,
 "height" : 830,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5421206616054.png",
 "alphabetWord" : "G",
 "alphabetName" : "G",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5444031319064.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd5",
 "yCoordinate" : 896,
 "xCoordinate" : 883,
 "width" : 622,
 "height" : 860,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7265238416126.png",
 "alphabetWord" : "H",
 "alphabetName" : "H",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7284513699698.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd4",
 "yCoordinate" : 910,
 "xCoordinate" : 1585,
 "width" : 636,
 "height" : 832,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5906245333310.png",
 "alphabetWord" : "I",
 "alphabetName" : "I",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5953900190755.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd3",
 "yCoordinate" : 914,
 "xCoordinate" : 2264,
 "width" : 530,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_1345106027078.png",
 "alphabetWord" : "J",
 "alphabetName" : "J",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_1367572118531.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd2",
 "yCoordinate" : 914,
 "xCoordinate" : 2876,
 "width" : 608,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5429965916682.png",
 "alphabetWord" : "K",
 "alphabetName" : "K",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_5449590400086.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd1",
 "yCoordinate" : 914,
 "xCoordinate" : 3578,
 "width" : 516,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7732237562545.png",
 "alphabetWord" : "L",
 "alphabetName" : "L",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7756760341103.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bd0",
 "yCoordinate" : 897,
 "xCoordinate" : 4122,
 "width" : 800,
 "height" : 858,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7195817362429.png",
 "alphabetWord" : "M",
 "alphabetName" : "M",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7224691713350.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bcf",
 "yCoordinate" : 1777,
 "xCoordinate" : 70,
 "width" : 652,
 "height" : 818,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2322417335360.png",
 "alphabetWord" : "N",
 "alphabetName" : "N",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2356158755935.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bce",
 "yCoordinate" : 1768,
 "xCoordinate" : 1794,
 "width" : 782,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6865319895532.png",
 "alphabetWord" : "O",
 "alphabetName" : "O",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6888162660303.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bcd",
 "yCoordinate" : 1768,
 "xCoordinate" : 860,
 "width" : 594,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2858625785638.png",
 "alphabetWord" : "P",
 "alphabetName" : "P",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2881320117278.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bcc",
 "yCoordinate" : 1771,
 "xCoordinate" : 1483,
 "width" : 802,
 "height" : 803,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4852094909220.png",
 "alphabetWord" : "Q",
 "alphabetName" : "Q",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4894730101723.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bcb",
 "yCoordinate" : 1771,
 "xCoordinate" : 3059,
 "width" : 590,
 "height" : 830,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7505186919893.png",
 "alphabetWord" : "R",
 "alphabetName" : "R",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_7539470899233.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bca",
 "yCoordinate" : 1769,
 "xCoordinate" : 3692,
 "width" : 582,
 "height" : 834,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4224527549791.png",
 "alphabetWord" : "S",
 "alphabetName" : "S",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_4248543536032.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc9",
 "yCoordinate" : 1774,
 "xCoordinate" : 4279,
 "width" : 600,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6057693975158.png",
 "alphabetWord" : "T",
 "alphabetName" : "T",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6082238639856.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc8",
 "yCoordinate" : 2622,
 "xCoordinate" : 74,
 "width" : 636,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6852692476200.png",
 "alphabetWord" : "U",
 "alphabetName" : "U",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_6878164864905.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc7",
 "yCoordinate" : 2608,
 "xCoordinate" : 856,
 "width" : 746,
 "height" : 864,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9656039857781.png",
 "alphabetWord" : "V",
 "alphabetName" : "V",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9671546763777.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc6",
 "yCoordinate" : 2626,
 "xCoordinate" : 1660,
 "width" : 986,
 "height" : 828,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9811777009394.png",
 "alphabetWord" : "W",
 "alphabetName" : "W",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_9837296722874.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc5",
 "yCoordinate" : 2622,
 "xCoordinate" : 2703,
 "width" : 664,
 "height" : 836,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_867150711964.png",
 "alphabetWord" : "X",
 "alphabetName" : "X",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_886864860985.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc4",
 "yCoordinate" : 2625,
 "xCoordinate" : 3453,
 "width" : 660,
 "height" : 830,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3738813985931.png",
 "alphabetWord" : "Y",
 "alphabetName" : "Y",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_3756965782169.png"
 },
 {
 "_id" : "5a4201d17274225b0a538bc3",
 "yCoordinate" : 2628,
 "xCoordinate" : 4182,
 "width" : 622,
 "height" : 824,
 "alphabetImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2854929524674.png",
 "alphabetWord" : "Z",
 "alphabetName" : "Z",
 "stencilImage" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/img_2886425328489.png"
 }
 ],
 "itemName" : "Second",
 "image" : {
 "thumbnail" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/picInApps\/profilePicture\/Profile_pic_Bcjutg.jpeg",
 "original" : "https:\/\/s3-us-west-2.amazonaws.com\/alphatubnew\/picInApps\/profilePicture\/Profile_pic_Bcjutg.jpeg"
 }
 }
 ]
 },
 "statusCode" : 200
 }
 */
