//
//  ForgotPasswordVC.swift
//  AlphaTubApp
//
//  Created by OSX on 19/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import ACFloatingTextfield_Swift

class ForgotPasswordVC: BaseVC {

    //MARK::- OUTLETS
    @IBOutlet weak var txtEmail: ACFloatingTextfield!
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        TFResponder.shared.addResponders([txtEmail])
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionSubmit(_ sender: UIButton) {
       if "".login(email: txtEmail.text, password: nil){
            hitAPI()
        }
    }
    
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    
    //MARK::- FUNCTIONS
    func hitAPI(){
        APIManager.shared.request(with: LoginEndpoint.forgetPassword(email: /txtEmail.text?.lowercased()), completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let vc = R.storyboard.login.successVC() else {return}
                vc.msg = AlertMessage.resetLinkSend.rawValue
                vc.email = self?.txtEmail.text
                self?.pushVC(vc)
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
        }, isLoaderNeeded: true)
    }
}
