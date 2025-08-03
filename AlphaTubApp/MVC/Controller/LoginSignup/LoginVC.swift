//
//  LoginVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import ACFloatingTextfield_Swift
import EZSwiftExtensions

class LoginVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var txtEmail: ACFloatingTextfield!
    @IBOutlet weak var txtPassword: ACFloatingTextfield!
    
    //MARK::- PROPERTIES
    var fromSplash = true
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        TFResponder.shared.addResponders([txtEmail , txtPassword])
        txtEmail.text = ""
        txtPassword.text = ""
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionSignUp(_ sender: UIButton) {
        self.view.endEditing(true)
        if fromSplash{
            guard let vc = R.storyboard.login.signupVC() else {return}
            vc.fromSplash = false
            pushVC(vc)
        }else{
            popVC()
        }
        
    }
    @IBAction func btnActionLogin(_ sender: Any) {
        self.view.endEditing(true)
        if "".login(email: txtEmail.text, password: txtPassword.text){
            loginAPI()
        }
    }
    @IBAction func btnActionBack(_ sender: UIButton) {
        self.view.endEditing(true)
        popVC()
    }
    @IBAction func btnActionForgotPassword(_ sender: UIButton) {
        self.view.endEditing(true)
        guard let vc = R.storyboard.login.forgotPasswordVC() else {return}
        pushVC(vc)
    }
    
    @IBAction func btnActionPassword(_ sender: UIButton) {
        sender.isSelected.toggle()
        txtPassword.isSecureTextEntry.toggle()
    }
}

extension LoginVC{
    //MARK::- API
    func loginAPI(){
        guard let version = ez.appVersion else {return}
        APIManager.shared.request(with: LoginEndpoint.login(role: Role.roleParent.rawValue, loginBy: LoginBy.email.rawValue
            , email: txtEmail.text?.lowercased()
            , password: txtPassword.text, socialId: nil, deviceType: DeviceConstants.deviceType.rawValue, deviceToken: DeviceConstants.deviceToken.rawValue, appVersion: version), completion: { [weak self] (res) in
                switch res{
                case .success(let res):
                    guard let res = res as? LoginModel else{return}
                    UserSingleton.shared.loggedInUser = res.data
                    guard let vc = R.storyboard.main.instantiateInitialViewController() else {return}
                    self?.present(vc, animated: true)
                case .failure(let msg):
                    Alerts.shared.show(alert: .error, message: msg, type: .info)
                }
            }, isLoaderNeeded: true)
    }
    
}


