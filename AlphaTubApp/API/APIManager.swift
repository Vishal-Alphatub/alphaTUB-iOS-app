//
//  APIManager.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 04/01/17.
//  Copyright © 2017 . All rights reserved.

import Foundation
import SwiftyJSON
import NVActivityIndicatorView
import ObjectMapper
import Alamofire

class APIManager : NSObject, NVActivityIndicatorViewable{
    
    typealias Completion = (Response) -> ()
    static let shared = APIManager()
    private lazy var httpClient : HTTPClient = HTTPClient()
    
    func request(with api : Router , completion : @escaping Completion , isLoaderNeeded : Bool)  {
        if isLoaderNeeded {
            Utility.functions.loader()
        }
        if !Alamofire.NetworkReachabilityManager()!.isReachable {
            Utility.functions.removeLoader()
            return completion(Response.failure(AlertMessage.noInternet.rawValue))
        }
        httpClient.postRequest(withApi: api,success: {[weak self] (data) in
            Utility.functions.removeLoader()
            guard let response = data else {
                completion(Response.failure(.none))
                return
            }
            var mappedModel:AnyObject?
            switch api.route {
            case APIConstants.login.rawValue , APIConstants.getProfile.rawValue , APIConstants.accessTokenLogin.rawValue , APIConstants.deleteData.rawValue:
                mappedModel = Mapper<LoginModel>().map(JSONObject: data)! as LoginModel
            case APIConstants.getData.rawValue:
                mappedModel = Mapper<LanguageModel>().map(JSONObject: data)! as LanguageModel
            case APIConstants.getSheets.rawValue:
                mappedModel = Mapper<LanguageModel>().map(JSONObject: data)! as LanguageModel
            case APIConstants.getAnalytics.rawValue:
                mappedModel = Mapper<GraphModel>().map(JSONObject : data)! as GraphModel
            case APIConstants.versioning.rawValue:
                mappedModel = Mapper<VersionModel>().map(JSONObject : data)! as VersionModel
            case APIConstants.getSheetsDetails.rawValue:
                mappedModel = Mapper<LanguageModel>().map(JSONObject : data)! as LanguageModel
                
            default :
                break
            }
            
            let json = JSON(response)
            print(json)
            if json[APIConstants.statusCode.rawValue].stringValue == Validate.invalidAccessToken.rawValue{
                self?.tokenExpired()
                return
            }
            
            let responseType = Validate(rawValue: json[APIConstants.statusCode.rawValue].stringValue) ?? .failure
            if responseType == Validate.success{
                completion(Response.success(mappedModel))
                return
            }
            else if responseType == Validate.fbError{
                completion(Response.failure(Validate.fbError.rawValue))
            }else{
                completion(Response.failure(json[APIConstants.message.rawValue].stringValue))
            }
            }, failure: {[weak self] (message) in
                Utility.functions.removeLoader()
                completion(Response.failure(message))
        })
    }
    
    //Request With Image
    
    func request(withImage api : Router , image : UIImage? , completion: @escaping Completion , isLoaderNeeded : Bool ){
        if isLoaderNeeded {
            Utility.functions.loader()
        }
        if !Alamofire.NetworkReachabilityManager()!.isReachable {
            Utility.functions.removeLoader()
            return completion(Response.failure(AlertMessage.noInternet.rawValue))
        }
        httpClient.postRequestWithSingleImage(withApi: api, image: image, success: {[weak self] (data) in
            Utility.functions.removeLoader()
            guard let response = data else {
                completion(Response.failure(.none)
                )
                return
            }
            var mappedModal:AnyObject?
            switch(api.route){
                
            case APIConstants.signup.rawValue , APIConstants.addEditPlayer.rawValue , APIConstants.editProfile.rawValue  ,APIConstants.uploadImage.rawValue:
                mappedModal = Mapper<LoginModel>().map(JSONObject: data)! as LoginModel
                
                
            default: break
            }
            let json = JSON(response)
            print("Json response : " , json)
            if json[APIConstants.statusCode.rawValue].stringValue == Validate.invalidAccessToken.rawValue{
                Utility.functions.removeLoader()
                self?.tokenExpired()
                return
            }
            let responseType = Validate(rawValue: json[APIConstants.statusCode.rawValue].stringValue) ?? .failure
            if responseType == Validate.success || responseType == Validate.successVerification{
                completion(Response.success(mappedModal))
                return
            }
            else{
                Utility.functions.removeLoader()
                completion(Response.failure(json[APIConstants.message.rawValue].stringValue))
            }
            
        }) { [weak self](message) in
            Utility.functions.removeLoader()
            completion(Response.failure(message))
        }
    }
    
    func tokenExpired(){
        AlertsClass.shared.showAlertController(withTitle: TitleType.alert.rawValue, message: AlertMessage.sessionExpired.rawValue, buttonTitles: [TitleType.login.rawValue]) { [weak self](tag) in
            let type = tag as AlertTag
            switch type{
            case .yes:
                // Alerts.shared.show(alert: .error, message: AlertMessage.sessionExpired.rawValue, type: .info)
                UserSingleton.shared.loggedInUser = nil
                guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
                guard let VC = R.storyboard.login.loginSignupVC() else {return}
                initialNavVC.viewControllers = [VC]
                UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromLeft , animations: { () -> Void in
                    UIApplication.shared.keyWindow?.rootViewController = initialNavVC
                }) { (completed) -> Void in
                }
            default : break
            }
        }
    }
}

extension UIViewController : NVActivityIndicatorViewable{
    
}
