//
//  LoginModel.swift
//  WhrzAtApp
//
//  Created by Sierra 4 on 04/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import ObjectMapper

class LoginModel: Mappable{
    var message: String?
    var data: RegisterUser?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class RegisterUser : Mappable{
    
    var adminDefaults : AdminDefault?
    var isAnyUpdate : Bool?
    var isForceUpdate : Bool?
    var lastPlayed : [LastPlayed]?
    var playerDetails : [KidData]?
    var updateMessage : String?
    var userDetails : UserDetail?
    var original : String?
    var thumbnail : String?
    
    required init?(map: Map){}
    
    func mapping(map: Map)
    {
        adminDefaults <- map["adminDefaults"]
        isAnyUpdate <- map["isAnyUpdate"]
        isForceUpdate <- map["isForceUpdate"]
        lastPlayed <- map["lastPlayed"]
        playerDetails <- map["playerDetails"]
        updateMessage <- map["updateMessage"]
        userDetails <- map["userDetails"]
        original <- map["original"]
        thumbnail <- map["thumbnail"]


    }
}

class UserDetail : Mappable{
    
    var accessToken : String?
    var email : String?
    var isEmailVerified : Bool?
    var isVerified : Bool?
    var name : String?
    var profilePic : ProfilePic?
    var rating : Int?
    var socialMediaLinks : SocialMediaLink?
    var userBio : String?
    var userName : String?
    var registeredBy : Int?
    
    required init?(map: Map){}
    
    func mapping(map: Map)
    {
        accessToken <- map["accessToken"]
        email <- map["email"]
        isEmailVerified <- map["isEmailVerified"]
        isVerified <- map["isVerified"]
        name <- map["name"]
        profilePic <- map["profilePic"]
        rating <- map["rating"]
        socialMediaLinks <- map["socialMediaLinks"]
        userBio <- map["userBio"]
        userName <- map["userName"]
        registeredBy <- map["registeredBy"]
    }
}

class SocialMediaLink : Mappable{
    var fbLink : String?
    var instaLink : String?
    var linkedinLink : String?
    var twitterLink : String?
    
    required init?(map: Map){}
    
    func mapping(map: Map){
        fbLink <- map["fbLink"]
        instaLink <- map["instaLink"]
        linkedinLink <- map["linkedinLink"]
        twitterLink <- map["twitterLink"]
    }
}





class AdminDefault : Mappable{
    
    var contactDetails : ContactDetail?
    var faqLink : String?
    var fbLink : String?
    var termsAndConditionLink : String?
    var relations : [String]?
    
    required init?(map: Map){}
    
    
    func mapping(map: Map)
    {
        contactDetails <- map["contactDetails"]
        faqLink <- map["faqLink"]
        fbLink <- map["fbLink"]
        termsAndConditionLink <- map["termsAndConditionLink"]
        relations <- map["relations"]
    }
}

class ContactDetail :  Mappable{
    
    var countryCode : String?
    var emailId : String?
    var phoneNumber : String?
    var websiteLink : String?
    
    required init?(map: Map){}
    
    
    func mapping(map: Map)
    {
        countryCode <- map["countryCode"]
        emailId <- map["emailId"]
        phoneNumber <- map["phoneNumber"]
        websiteLink <- map["websiteLink"]
        
    }
}

class KidData :  Mappable{
    var v : Int?
    var id : String?
    var dob : String?
    var isBlocked : Bool?
    var isDeleted : Bool?
    var name : String?
    var profilePic : ProfilePic?
    var registrationDate : String?
    var relation : String?
    var userId : String?
    
    required init?(map: Map){}
    required init?(){}
    func mapping(map: Map)
    {
        v <- map["__v"]
        id <- map["_id"]
        dob <- map["dob"]
        isBlocked <- map["isBlocked"]
        isDeleted <- map["isDeleted"]
        name <- map["name"]
        profilePic <- map["profilePic"]
        registrationDate <- map["registrationDate"]
        relation <- map["relation"]
        userId <- map["userId"]
        
}
}

class LastPlayed : Mappable{
    var id : String?
    var itemId  : ItemDetailData?
    
    
    required init?(map: Map) {
    }
    func mapping(map: Map) {
        
        id <- map["_id"]
        itemId <- map["itemId"]
    }
}

class ItemDetailData : Mappable{
    
    var id  : String?
    var itemName :String?
    var image : ProfilePic?
    
    required init?(map: Map) {
    }
    
    func mapping(map: Map) {
        
        id <- map["_id"]
        itemName <- map["itemName"]
        image <- map["image"]
    }
    
}

class ProfilePic :  Mappable{
    
    var original : String?
    var thumbnail : String?
    var new : String?
    
    required init?(map: Map){}
    
    func mapping(map: Map)
    {
        original <- map["thumbnail"]
        thumbnail <- map["thumbnail"]
        new <- map["original"]
        
    }
}


