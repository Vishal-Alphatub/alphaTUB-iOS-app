//
//  BaseVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import UIKit
import IQKeyboardManager
import EZSwiftExtensions

class BaseVC: UIViewController  {
    
    //MARK::- OVERRIDE FUNCTION
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        ISMessages.hideAlert(animated: true)
        self.view.endEditing(true)
    }
    
    
    //MARK::- FUNCTION OPEN SETTING
    func openSetting(){
        guard let settingsUrl = URL(string:UIApplicationOpenSettingsURLString) else { return }
        if #available(iOS 10.0, *) {
            UIApplication.shared.open(settingsUrl, options: [:], completionHandler: nil)
        } else {
            // Fallback on earlier versions
            let settingsUrl = URL(string: UIApplicationOpenSettingsURLString)
            if let url = settingsUrl {
                UIApplication.shared.openURL(url)
            }
        }
    }
    
    //MARK::- FUNCTION SHOW ALERT
    func showAlert(title : String , desc : String, btn : String , isCancel : Bool ,  success : @escaping () -> ()){
        let refreshAlert = UIAlertController(title: title, message: desc, preferredStyle: UIAlertControllerStyle.alert)
        
        refreshAlert.addAction(UIAlertAction(title: btn, style: .default, handler: { (action: UIAlertAction!) in
            refreshAlert .dismiss(animated: true, completion: nil)
            success()
        }))
        if isCancel{
        refreshAlert.addAction(UIAlertAction(title: TitleType.cancel.rawValue, style: .default, handler: { (action: UIAlertAction!) in
            refreshAlert .dismiss(animated: true, completion: nil)
        }))}
        self.present(refreshAlert, animated: true, completion: nil)
    }
    
    func showCustomAlert(title : String? , desc : String? , buttons : [String]? , success : @escaping () -> ()){
        AlertsClass.shared.showAlertController(withTitle: /title, message: /desc, buttonTitles: buttons ?? []) { (value) in
            let type = value as AlertTag
            switch type {
            case .yes:
                success()
            default:
                break
            }
        }
    }
}

//MARK:- EXTENSION LOGOUT
extension BaseVC {
    func logOut(){
        UserSingleton.shared.loggedInUser = nil
        guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
        guard let VC = R.storyboard.login.loginSignupVC() else {return}
        initialNavVC.viewControllers = [VC]
        UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromLeft , animations: { () -> Void in
            UIApplication.shared.keyWindow?.rootViewController = initialNavVC
        }) { (completed) -> Void in
        }
    }
    
    
}


//MARK::- DELEGATE

