//
//  ChangePasswordVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import ACFloatingTextfield_Swift

class ChangePasswordVC: BaseVC  {

    //MARK::- OUTLETS
    @IBOutlet weak var txtOld: ACFloatingTextfield!
    @IBOutlet weak var txtNew: ACFloatingTextfield!
    @IBOutlet weak var txtConfirm: ACFloatingTextfield!
    
    //MARK::- PROPERTIES
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        TFResponder.shared.addResponders([txtOld , txtNew , txtConfirm])
    }
    
    //MARK::- BUTTON ACTION
    
    @IBAction func btnActionOld(_ sender: UIButton) {
        sender.isSelected.toggle()
        txtOld.isSecureTextEntry.toggle()
    }
    @IBAction func btnActionNew(_ sender: UIButton) {
        sender.isSelected.toggle()
        txtNew.isSecureTextEntry.toggle()
    }
    @IBAction func btnActionConfirm(_ sender: UIButton) {
        sender.isSelected.toggle()
        txtConfirm.isSecureTextEntry.toggle()
    }
    
    
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    @IBAction func btnActionDone(_ sender: UIButton) {
        self.view.endEditing(true)
        if "".validateChangePassword(old: txtOld?.text, new: txtNew?.text, confirm: txtConfirm?.text){
            changePasswordAPI()
        }
    }
}

//MARK::- API
extension ChangePasswordVC{
    func changePasswordAPI(){
        APIManager.shared.request(with: HomeEndpoint.changePassword(old: txtOld.text, new: txtNew.text), completion: { [weak self](res) in
            switch res{
            case .success(_):
                self?.popVC()
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
        }, isLoaderNeeded: true)
    }
}
