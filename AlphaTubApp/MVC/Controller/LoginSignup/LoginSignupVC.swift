//
//  LoginSignupVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import IBAnimatable
import EZSwiftExtensions
import CZPicker

typealias socialLoginDict = (String?,String?,String?,String?,String?)?

class LoginSignupVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var btnPort: AnimatableButton!

    
    //MARK::- PROPERTIES
    var socialDict : socialLoginDict?
    let picker = CZPickerView(headerTitle: TitleType.port.rawValue, cancelButtonTitle: TitleType.cancel.rawValue, confirmButtonTitle: TitleType.confirm.rawValue)
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPicker(picker: picker)
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionSignup(_ sender: AnimatableButton) {
        guard let vc = R.storyboard.login.signupVC() else {return}
        vc.fromSplash = true
        pushVC(vc)
    }
    
    @IBAction func btnActionLogin(_ sender: AnimatableButton) {
        guard let vc = R.storyboard.login.loginVC() else {return}
        vc.fromSplash = true
        pushVC(vc)
    }
    @IBAction func btnActionFacebook(_ sender: AnimatableButton) {
        Utility.functions.loader()
        SocialNetworkClass.shared.facebookLogin {[weak self](fbId, name, email, img) in
            Utility.functions.removeLoader()
            self?.socialDict = (fbId, nil, email, img, name)
            self?.socialLogin()
        }
    }
}

//MARK::- API
extension LoginSignupVC{
    
    //MARK::- FUNCTIONS
    func socialLogin(){
        guard let version = ez.appVersion else {return}
        APIManager.shared.request(with: LoginEndpoint.login(role: Role.roleParent.rawValue, loginBy: LoginBy.social.rawValue, email: nil, password: nil, socialId: socialDict??.0, deviceType: DeviceConstants.deviceType.rawValue, deviceToken: DeviceConstants.deviceToken.rawValue, appVersion: version), completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LoginModel else{return}
                UserSingleton.shared.loggedInUser = res.data
                guard let vc = R.storyboard.main.instantiateInitialViewController() else {return}
                self?.present(vc, animated: true)
                
            case .failure(let msg):
                if msg == Validate.fbError.rawValue{
                    self?.facebookSignup()
                }else{
                    Alerts.shared.show(alert: .error, message: msg, type: .info)}
            }
            }, isLoaderNeeded: true)
    }
    
    func facebookSignup(){
        guard let version = ez.appVersion else {return}
        if socialDict??.2 == nil{
            guard let vc = R.storyboard.login.signupVC() else{return}
            vc.fromSplash = true
            vc.dict = self.socialDict
            vc.fromFb = true
            pushVC(vc)
        }else{
            APIManager.shared.request(withImage: LoginEndpoint.signup(role: Role.roleParent.rawValue, name: socialDict??.4, email: socialDict??.2, password: nil, socialId: socialDict??.0, registerBy: RegisteredBy.social.rawValue, deviceToken: DeviceConstants.deviceToken.rawValue, appVersion: version, socialImageUrl: socialDict??.3), image: nil, completion: { [weak self] (res) in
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
    func setupPicker(picker : CZPickerView?){
       let tap = UITapGestureRecognizer(target: self, action: #selector(LoginSignupVC.handleTap(_:)))
        tap.numberOfTapsRequired = 7
        btnPort?.addGestureRecognizer(tap)
        picker?.delegate = self
        picker?.dataSource = self
        picker?.confirmButtonBackgroundColor = UIColor.blue()
        picker?.confirmButtonNormalColor = UIColor.white
        picker?.needFooterView = true
        picker?.headerBackgroundColor = UIColor.blue()
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer){
        picker?.show()
    }
}


//MARK::- CZPICKER DELEGATE
extension LoginSignupVC: CZPickerViewDelegate, CZPickerViewDataSource {
    func czpickerView(_ pickerView: CZPickerView!, imageForRow row: Int) -> UIImage! {
        return nil}
    func numberOfRows(in pickerView: CZPickerView!) -> Int {
        return arr.count}
    func czpickerView(_ pickerView: CZPickerView!, titleForRow row: Int) -> String! {
        return arr[row]}
    func czpickerViewDidClickCancelButton(_ pickerView: CZPickerView!) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)}
    func czpickerView(_ pickerView: CZPickerView!, didConfirmWithItemAtRow row: Int) {
        btnPort.setTitle(arr[row] , for : .normal)
        UserSingleton.shared.basePath = arrPort[row]
    }
}



