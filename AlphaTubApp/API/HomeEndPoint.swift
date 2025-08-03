
//  Home.swift
//  APISampleClass
//
//  Created by Aseem 13 on 23/02/17.
//  Copyright © 2017 . All rights reserved.


import UIKit
import Alamofire

enum HomeEndpoint{
    case addEditPlayers(relation: String? , name: String? , dob : String? , id : String?)
    case getProfile(role : String?)
    case changePassword(old : String? , new : String?)
    case getData(flag : String? , skip : String? , limit : String? , size : String? , language : String?)
    case addEditSheets(sheetId : String? , language : String? , size : String? , purchaseType : String? , itemName : String? , desc : String? , price : String? , image : String? , data : String? , imageThumb : String?)
    case uploadimage(imageOf : String?)
    case getSheets(flag : String? , skip : String? , limit : String? , id : String?)
    case deleteData(flag : String? , id : String?)
    case play(playerId : String? , sheetId : String? , timeOffset : String?, playType : String? , startDateTime : String? , endDateTime : String? ,  totalPlayTime : String? , totalCharacter : String? , totalWrong : String? , totalRight : String? , totalNotAnswered : String?)
    case getAnalytics(playerId : String? , sheetId : String?  , startDateTime : String? , endDateTime  : String? , timeOffset : String? , playType : String)
    case getSheetDetails(id : String?)
    
}

extension HomeEndpoint : Router{
    
    var route : String  {
        switch self {
        case .addEditPlayers(_):
            return APIConstants.addEditPlayer.rawValue
        case .getProfile(_):
            return APIConstants.getProfile.rawValue
        case .changePassword(_):
            return APIConstants.changePassword.rawValue
        case .getData(_):
            return APIConstants.getData.rawValue
        case .addEditSheets(_):
            return APIConstants.addEditSheets.rawValue
        case .uploadimage(_):
            return APIConstants.uploadImage.rawValue
        case .getSheets(_):
            return APIConstants.getSheets.rawValue
        case .deleteData(_):
            return APIConstants.deleteData.rawValue
        case .play(_):
            return APIConstants.storeGameAnalytics.rawValue
        case .getAnalytics(_):
            return APIConstants.getAnalytics.rawValue
        case .getSheetDetails(_):
            return APIConstants.getSheetsDetails.rawValue
        }
    }
    
        
    var parameters: OptionalDictionary{
        return format()
    }
    
    func format() -> OptionalDictionary {
        
        switch self {
        case .addEditPlayers(let relation,let name, let dob , let id):
            return Parameters.addEditPlayer.map(values : [relation , name , dob , id])
        case .getProfile(let role):
            return Parameters.getProfile.map(values: [role])
        case .changePassword(let old, let new):
            return Parameters.changePassword.map(values : [old , new])
        case .getData(let flag , let skip , let limit , let size  ,let language):
            return Parameters.getData.map(values: [flag , skip , limit , size , language])
        case .addEditSheets(let sheetId, let language, let size, let purchaseType, let itemName, let desc, let price, let image, let data , let imageThumb):
            return Parameters.addEditSheets.map(values: [sheetId , language , size , purchaseType , itemName , desc , price , image , data , imageThumb])
        case .uploadimage(let imageOf):
            return Parameters.uploadImage.map(values: [imageOf])
        case .getSheets(let flag, let skip, let limit , let id):
            return Parameters.getSheets.map(values: [flag , skip , limit , id])
        case .deleteData(let flag, let id):
            return Parameters.deleteData.map(values: [flag , id])
        case .play(let playerId, let sheetId, let timeOffset, let playType, let startDateTime, let endDateTime, let totalPlayTime, let totalCharacter  , let totalWrong , let totalRight  , let totalNotAnswered ):
            return Parameters.storeGameAnalytics.map(values: [playerId  , sheetId , timeOffset , playType , startDateTime , endDateTime , totalPlayTime , totalCharacter , totalWrong , totalRight , totalNotAnswered])
        case .getAnalytics(let playerId, let sheetId, let startDateTime, let endDateTime, let timeOffset, let playType):
            return Parameters.getAnalytics.map(values : [playerId , sheetId , startDateTime , endDateTime , timeOffset , playType])
        case .getSheetDetails(let id):
            return Parameters.getSheetDetails.map(values : [id])
        }
    }
    
    var method : Alamofire.HTTPMethod {
        switch self {
        case .addEditPlayers(_) , .changePassword(_) , .addEditSheets(_) , .uploadimage(_) , .play(_):
            return .put
        case .getProfile(_) , .getData(_) , .getSheets(_) , .getAnalytics(_) , .getSheetDetails(_) :
            return .get
        case .deleteData(_):
            return .delete
        default:
            return .post
        }
    }
    
    var baseURL: String{
        //return APIConstants.basePath.rawValue
        return /UserSingleton.shared.basePath
    }
}
