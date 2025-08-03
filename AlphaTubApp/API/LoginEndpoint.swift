//
//  Login.swift
//  APISampleClass
//
//  Created by cbl20 on 2/23/17.
//  Copyright © 2017 . All rights reserved.
//

import UIKit
import Alamofire

enum LoginEndpoint {
    
    case login(role : String?  , loginBy : String? , email : String?  , password : String? , socialId : String? , deviceType : String? , deviceToken : String? , appVersion : String?)
    case signup(role : String? , name : String?, email : String? , password : String? , socialId : String? , registerBy : String?  ,deviceToken : String? , appVersion : String? , socialImageUrl : String?)
    case logout()
    case accessTokenLogin(role : String? , deviceType : String?, deviceToken : String? , appVersion : String? , skip : String? , limit : String?)
    case editProfile(role : String? ,name : String? , email : String?)
    
    case forgetPassword(email : String?)
    case versioning()
}


extension LoginEndpoint : Router{
    
    var route : String  {
        switch self {
        case .login(_):
            return APIConstants.login.rawValue
        case .signup(_):
            return APIConstants.signup.rawValue
        case .logout():
            return APIConstants.logout.rawValue
        case .accessTokenLogin(_):
            return APIConstants.accessTokenLogin.rawValue
        case .editProfile(_):
            return APIConstants.editProfile.rawValue
        case .forgetPassword(_):
            return APIConstants.forgetPassword.rawValue
        case .versioning:
            return APIConstants.versioning.rawValue
        }
    }
    
    var parameters: OptionalDictionary{
        return format()
    }
    
    
    func format() -> OptionalDictionary {
        switch self {
            //        let timeoffset = ((NSTimeZone.local as NSTimeZone).secondsFromGMT / 60).description

        case .login(let role , let loginBy , let email , let password , let socialId , let deviceType , let deviceToken , let appVersion ):
            return Parameters.login.map(values : [role , loginBy , email, password , socialId , deviceType , deviceToken , appVersion])
        case .signup(let role, let name, let email, let password, let socialId, let registerBy, let deviceToken, let appVersion, let socialImageUrl):
            return Parameters.signup.map(values : [role , name , email , password , socialId , registerBy , deviceToken , appVersion , socialImageUrl , DeviceConstants.deviceType.rawValue])
        case .logout():
            return Parameters.logout.map(values : [])
        case .accessTokenLogin(let role, let deviceType, let deviceToken, let appVersion, let skip, let limit):
            return Parameters.accessTokenLogin.map(values : [role , deviceType , deviceToken , appVersion , skip  , limit])
        case .editProfile(let role , let name , let email ):
            return Parameters.editProfile.map(values: [role ,name , email , ""])
        case .forgetPassword(let email):
            return Parameters.forgetPassword.map(values : [email])
        case .versioning():
            return Parameters.versioning.map(values : [DeviceConstants.deviceType.rawValue])
        }
    }
    
    var method : Alamofire.HTTPMethod {
        switch self {
            
        case .login(_) , .logout() , .accessTokenLogin(_) , .editProfile(_) , .forgetPassword(_):
            return .put
        case .signup(_):
            return .post
        default :
            return .get
        }
    }
    
    var baseURL: String{
        //return APIConstants.basePath.rawValue
        return /UserSingleton.shared.basePath

    }
    
}
