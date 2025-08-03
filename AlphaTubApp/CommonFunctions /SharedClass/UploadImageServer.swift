//
//  UploadImageServer.swift
//  AlphaTubApp
//
//  Created by OSX on 20/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import Alamofire

class UploadImageServer: NSObject {
    
    static let shared = UploadImageServer()
    
    func uploadImage(img : UIImage? , imageOf : String? , success  :  @escaping ([String]) -> () , failure : @escaping (String) -> ())  {
        APIManager.shared.request(withImage: HomeEndpoint.uploadimage(imageOf : imageOf), image: img, completion: { (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LoginModel else {return}
                success([/res.data?.thumbnail , /res.data?.original])
                
            case .failure(_):
                Alerts.shared.show(alert: .error, message: AlertMessage.unableToUpload.rawValue, type: .info)
                failure("")
                return
            }
        }, isLoaderNeeded: true)
    }
    
    
    //    func uploadImageAWS(img : UIImage? , success  :  @escaping (String) -> ()) {
    //        if !Alamofire.NetworkReachabilityManager()!.isReachable{
    //            Alerts.shared.show(alert: .error, message:  AlertMessage.noInternet.rawValue , type: .info)
    //            return
    //        }
    //        S3.upload(image: img , success: { (key) in
    //            print(APIConstants.appImageUrl.rawValue + /key)
    //            success(APIConstants.appImageUrl.rawValue + /key)
    //        }, failure: { (error) in
    //            Alerts.shared.show(alert: .error, message:  error ?? AlertMessage.noInternet.rawValue , type: .info)
    //        })
    //    }
}

