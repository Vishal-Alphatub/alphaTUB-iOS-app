//
//  SuccessVC.swift
//  AlphaTubApp
//
//  Created by OSX on 19/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit

class SuccessVC: BaseVC {

    //MARK::- OUTLETS
    @IBOutlet weak var lblText: UILabel!
    @IBOutlet weak var lblmail: UILabel!
    
    var msg : String?
    var email : String?
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        lblText.text = msg
        lblmail.text = /email
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionDone(_ sender: UIButton) {
        gotoHome()
    }
    @IBAction func btnActionEmailOpen(_ sender: UIButton) {
    }
    
    //MARK::- FUNCTIONS
    func gotoHome(){
        guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
        guard let VC = R.storyboard.login.loginSignupVC() else {return}
        initialNavVC.viewControllers = [VC]
        UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromLeft , animations: { () -> Void in
            UIApplication.shared.keyWindow?.rootViewController = initialNavVC
        }) { (completed) -> Void in
        }
    }
}
