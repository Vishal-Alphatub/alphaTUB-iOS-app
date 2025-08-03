//
//  SignupVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import ACFloatingTextfield_Swift
import EZSwiftExtensions

class SignupVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var txtName: ACFloatingTextfield!
    @IBOutlet weak var btnShowPwd: UIButton!
    @IBOutlet weak var txtEmail: ACFloatingTextfield!
    @IBOutlet weak var txtPassword: ACFloatingTextfield!
    
    //MARK::- PROPERTIES
    var fromSplash = true
    var fromFb = false
    var dict : socialLoginDict?
    
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(true)
    }
    
    private func supportedInterfaceOrientations() -> UIInterfaceOrientationMask {
        return UIInterfaceOrientationMask.landscapeLeft
    }
    private func shouldAutorotate() -> Bool {
        return true
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        TFResponder.shared.addResponders(fromFb ? [txtName , txtEmail] : [txtName , txtEmail , txtPassword])
        onViewWillAppear()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionLogin(_ sender: UIButton) {
        self.view.endEditing(true)
        if fromSplash{
            guard let vc = R.storyboard.login.loginVC() else {return}
            vc.fromSplash = false
            pushVC(vc)
        }else{
            popVC()
        }
    }
    @IBAction func btnActionBack(_ sender: UIButton) {
        self.view.endEditing(true)
        popVC()
    }
    @IBAction func btnActionShowPwd(_ sender: UIButton) {
        sender.isSelected.toggle()
        txtPassword.isSecureTextEntry.toggle()
    }
    
    @IBAction func btnActionSignup(_ sender: UIButton) {
        self.view.endEditing(true)
        if "".signUp(name: txtName.text, email: txtEmail.text, password: fromFb ? nil : txtPassword.text){
            signupAPI()
        }
    }
}

extension SignupVC{
    //MARK::- FUNCTIONS
    func onViewWillAppear(){
        txtName.text = dict??.4
        txtEmail.text = ""
        txtPassword.text = ""
        txtPassword?.isHidden = fromFb
        btnShowPwd.isHidden = fromFb
    }
    
    //MARK::- API
    func signupAPI(){
        guard let version = ez.appVersion else {return}
        APIManager.shared.request(withImage: LoginEndpoint.signup(role: Role.roleParent.rawValue , name:  txtName.text, email: txtEmail.text?.lowercased(), password: fromFb ? nil : txtPassword.text, socialId: fromFb ? dict??.0 : nil , registerBy: fromFb ? RegisteredBy.social.rawValue : RegisteredBy.email.rawValue, deviceToken: DeviceConstants.deviceToken.rawValue, appVersion: version, socialImageUrl: fromFb ? dict??.3 : nil), image : nil , completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LoginModel else {return}
                if (self?.fromFb ?? false){
                    UserSingleton.shared.loggedInUser = res.data
                    guard let vc = R.storyboard.main.instantiateInitialViewController() else {return}
                    self?.present(vc, animated: true)
                }else{
                    guard let vc = R.storyboard.login.successVC() else {return}
                    vc.msg = /res.message
                    vc.email = self?.txtEmail.text
                    self?.pushVC(vc)
                }
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }    
}
