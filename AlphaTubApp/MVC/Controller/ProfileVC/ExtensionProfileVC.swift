//
//  ExtensionProfileVC.swift
//  AlphaTubApp
//
//  Created by OSX on 03/01/18.
//  Copyright © 2018 OSX. All rights reserved.
//

import EZSwiftExtensions

//MARK::- API
extension ProfileVC{
    func logoutAPI(){
        APIManager.shared.request(with: LoginEndpoint.logout(), completion: { [weak self] (res) in
            switch res{
            case .success(_):
                self?.logOut()
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }
    
    func deleteKid(index : Int){
        guard let user = UserSingleton.shared.loggedInUser else {return}
        APIManager.shared.request(with: HomeEndpoint.deleteData(flag: FlagType.player.rawValue, id: /self.arrData?[index].id), completion: { [weak self] (res) in
            switch res{
            case .success(_):
                Alerts.shared.show(alert: .success, message: AlertMessage.playerDeleted.rawValue, type: .success)
                self?.arrData?.remove(at: index)
                self?.tableViewDataSource?.items = self?.arrData
                user.playerDetails = self?.arrData
                UserSingleton.shared.loggedInUser = user
                self?.tableView.reloadData()
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
        
    }
    
    func accessTokenAPI(){
        guard let version = ez.appVersion else {return}
        APIManager.shared.request(with: LoginEndpoint.accessTokenLogin(role: Role.roleParent.rawValue, deviceType: DeviceConstants.deviceType.rawValue, deviceToken: DeviceConstants.deviceToken.rawValue, appVersion: version, skip: "0", limit: "0"), completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LoginModel else{return}
                UserSingleton.shared.loggedInUser = res.data
                self?.setProfile()
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }
    func editProfileAPI(){
        APIManager.shared.request(withImage: LoginEndpoint.editProfile(role: Role.roleParent.rawValue, name: txtName.text?.trimmed()
            , email: txtEmail.text), image: imgParent, completion: { [weak self] (res) in
                switch res{
                case .success(let res):
                    guard let res = res as? LoginModel else{return}
                    self?.btnChangeEmail.isSelected.toggle()
                    self?.editingStatus(val : self?.btnChangeEmail.isSelected ?? true)
                    UserSingleton.shared.loggedInUser = res.data
                    Alerts.shared.show(alert: .success, message: AlertMessage.profileUpdated.rawValue, type: .success)
                    
                case .failure(let msg):
                    
                    Alerts.shared.show(alert: .error, message: msg, type: .info)
                }
            }, isLoaderNeeded: true)
    }
}
