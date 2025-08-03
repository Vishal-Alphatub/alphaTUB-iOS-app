//
//  ResumeRestartVC.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit

//MARK::- PROTOCOL
protocol GameFunction{
    func restart()
    func quit()
    func resume()
    
}

class ResumeRestartVC: BaseVC {
    
    //MARK::- PROPERTIES
    var delegate : GameFunction?
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    //MARK::- BUTTON ACTIONS
    
    @IBAction func btnActionResume(_ sender: UIButton) {
        delegate?.resume()
        self.dismiss(animated: false, completion: nil)
    }
    @IBAction func btnActionRestart(_ sender: UIButton) {
        delegate?.restart()
        self.dismiss(animated: false, completion: nil)
    }
    
    @IBAction func btnActionQuit(_ sender: UIButton) {
        showCustomAlert(title: TitleType.alert.rawValue, desc: AlertMessage.quitMsg.rawValue, buttons: [TitleType.quit.rawValue , TitleType.cancel.rawValue]) {
            self.delegate?.quit()
            self.dismiss(animated: false, completion: nil)
        }
    }
}
