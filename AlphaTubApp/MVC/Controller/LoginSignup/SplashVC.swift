//
//  SplashVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import EZSwiftExtensions

class SplashVC: BaseVC {
    
    //MARK::- OUTLETS
    var btnClicked : Bool = false  // "false" -> Versioning Enabled
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        UserSingleton.shared.basePath = APIConstants.basePath.rawValue
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        if !btnClicked {
            checkVersioning()
        }else{
            normalFlow()
        }
    }
}

//MARK::- EXTENSION
extension SplashVC{
    //MARK::- API
    func checkVersioning() {
        APIManager.shared.request(with: LoginEndpoint.versioning(), completion: { [weak self] (response) in
            switch response{
            case .success(let responseValue):
                guard let temp = responseValue as? VersionModel else{return}
                guard let version = ez.appVersion else{return}
                guard let ver = Double(version) else{return}
                guard let criticalVersion = (temp.data?.criticalIOSVersion == 100 ? 0 : temp.data?.criticalIOSVersion) else {return}
                guard let latestVersion = (temp.data?.latestIOSVersion == 100 ? 0 : temp.data?.latestIOSVersion)  else {return}
                print(ver)
                if ver < (criticalVersion){
                    self?.forceUpdate(title: TitleType.update.rawValue, description: TitleType.forceUpdate.rawValue)
                }
                else if  ver < (latestVersion){
                    self?.normalUpdate(title: TitleType.update.rawValue, description: TitleType.normalUpdate.rawValue)
                }
                else{
                    self?.normalFlow()
                }
            case .failure(_):
                self?.normalFlow()
            }
            }, isLoaderNeeded: true)
    }
    
    //MARK::- FUNCTIONS
    func forceUpdate(title : String? ,description : String?){
        showAlert(title : title ,description : description ,buttonTitles : [TitleType.update.rawValue])
    }
    
    func normalUpdate(title : String? ,description : String?){
        showAlert(title : title ,description : description , buttonTitles : [TitleType.update.rawValue , TitleType.skip.rawValue] )
    }
    func normalFlow(){
        if UserSingleton.shared.loggedInUser != nil{
            guard let vc = R.storyboard.main.instantiateInitialViewController() else {return}
            self.presentVC(vc)
        }
        else{
            guard let vc = R.storyboard.login.tutorialVCViewController() else {return}
            _ = self.navigationController?.pushViewController(vc, animated: false)
            return
        }
    }
    func showAlert(title : String? , description : String? , buttonTitles :[String]){
        AlertsClass.shared.showAlertController(withTitle: /title, message: /description, buttonTitles: buttonTitles) {[weak self] (value) in
            let type = value as AlertTag
            switch type {
            case .yes:
                if self?.btnClicked == false {
                    self?.checkVersioning()
                }
                guard let urlStr = URL(string: /APIConstants.version.rawValue) else {return}
                UIApplication.shared.openURL(urlStr)
                
            default:
                self?.normalFlow()
                return
            }
        }
    }
    
    func openUrl(){
        guard let urlStr = URL(string: APIConstants.version.rawValue) else {return}
        if #available(iOS 10.0, *) {
            UIApplication.shared.open(urlStr, options: [:], completionHandler: nil)
        } else {
            UIApplication.shared.openURL(urlStr)
        }
    }
}

