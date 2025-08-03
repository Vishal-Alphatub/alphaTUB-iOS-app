//  HTTPClient.swift
//  BusinessDirectory
//
//  Created by Aseem 13 on 04/01/17.
//  Copyright © 2017 . All rights reserved.

import Foundation
import Alamofire
import EZSwiftExtensions

typealias HttpClientSuccess = (Any?) -> ()
typealias HttpClientFailure = (String) -> ()

class HTTPClient {
    
    func JSONObjectWithData(data: NSData) -> Any? {
        do { return try JSONSerialization.jsonObject(with: data as Data, options: []) }
        catch { return .none }
    }
    
    func postRequest(withApi api : Router  , success : @escaping HttpClientSuccess , failure : @escaping HttpClientFailure ){
        var params : [String : Any]?
        let fullPath = api.baseURL + api.route
        let method = api.method
        let header : [String : String]?
        switch api.route{
        default:
            params = api.parameters
        }
        
        switch api.route{
        case APIConstants.accessTokenLogin.rawValue , APIConstants.getProfile.rawValue , APIConstants.logout.rawValue , APIConstants.changePassword.rawValue , APIConstants.getData.rawValue , APIConstants.addEditSheets.rawValue , APIConstants.getSheets.rawValue , APIConstants.deleteData.rawValue , APIConstants.storeGameAnalytics.rawValue , APIConstants.getAnalytics.rawValue , APIConstants.getSheetsDetails.rawValue :
            header = getHeader()
            
        default:
            header = nil
        }
        print(fullPath)
        print(params ?? "")
        Alamofire.request(fullPath, method: method, parameters: params, encoding: URLEncoding.default, headers: header).responseJSON { (response) in
            switch response.result {
            case .success(let data):
                success(data)
            case .failure(let error):
                failure(error.localizedDescription)
            }
        }
    }
    
    func postRequestWithSingleImage(withApi api : Router,image : UIImage?, success : @escaping HttpClientSuccess , failure : @escaping HttpClientFailure){
        guard let params = api.parameters else {failure("empty"); return}
        let fullPath = api.baseURL + api.route
        let header : [String : String]?
        var imag = "profilePic"
        switch api.route{
        case APIConstants.addEditPlayer.rawValue , APIConstants.editProfile.rawValue:
            header = getHeader()
        case APIConstants.uploadImage.rawValue:
            header = nil
            imag = "image"
        default:
            header = nil
        }
        print(fullPath)
        print(params)
        Alamofire.upload(multipartFormData: { (multipartFormData) in
            if let img = image {
                guard let img = img.resize(with: 800) else {return}
                guard let imageData = UIImageJPEGRepresentation(img , 0.3) else {return}
                multipartFormData.append(imageData, withName: imag, fileName: "image.jpeg", mimeType: "image/jpeg")
            }
            for (key, value) in params {
                multipartFormData.append((value as AnyObject).data(using: String.Encoding.utf8.rawValue)!, withName: key)
            }
            
        }, to: fullPath , method : api.method   , headers : header) { (encodingResult) in
            switch encodingResult {
            case .success(let upload,_,_):
                upload.responseJSON { response in
                    switch response.result {
                    case .success(let data):
                        success(data)
                    case .failure(let error):
                        failure(error.localizedDescription)
                    }
                }
            case .failure(let encodingError):
                print(encodingError)
            }
        }
    }
    
    //MARK:- Get Header
    func getHeader(contentType : Bool = false) -> [String : String]? {
        let header  = [ "authorization" : "bearer " + /getAccessToken(), "Response Content Type" : "application/json"]
        print(header)
        return header
    }
    
    //MARK:- GetAccessToken
    func getAccessToken() -> String{
        guard let user = UserSingleton.shared.loggedInUser else{return String()}
        return /user.userDetails?.accessToken
    }
}
