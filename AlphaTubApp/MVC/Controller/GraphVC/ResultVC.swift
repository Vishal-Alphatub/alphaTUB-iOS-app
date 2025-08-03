//
//  ResultVC.swift
//  AlphaTubApp
//
//  Created by OSX on 05/01/18.
//  Copyright © 2018 OSX. All rights reserved.

import UIKit

class ResultVC: BaseVC {

    //MARK::- OUTLETS
    @IBOutlet weak var lblCorrect: UILabel!
    @IBOutlet weak var lblWrong: UILabel!
    @IBOutlet weak var lblTotal: UILabel!
    @IBOutlet weak var img1: UIImageView!
    @IBOutlet weak var img2: UIImageView!
    @IBOutlet weak var lbl1: UILabel!
    @IBOutlet weak var lbl2: UILabel!
    @IBOutlet weak var lblText: UILabel!
    
    //MARK::- Properties
    var correct  : String?
    var wrong : String?
    var total : String?
    var time  : String?
    var isTimeGame = false
    var selectedIndex = 0
    var kidData : KidData?
    var sheetData : ListData?
    
    //MARK::- LIFE CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        img2.isHidden = true
        lbl2.isHidden = true
        lblTotal.isHidden  = true
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTION

    @IBAction func btnActionOk(_ sender: UIButton) {
        
        guard let vc = R.storyboard.main.graphVC() else {return}
        vc.kidData = self.kidData
        vc.sheetData = self.sheetData
        vc.isHome = true
        vc.selectedIndex = selectedIndex
        pushVC(vc)
       // self.gotoHome()
    }
    
    //MARK::- FUNCTIONS
    func onViewDidLoad(){
        lblCorrect.text = /correct
        lblWrong.text = /wrong
        lblTotal.text = /total
        if isTimeGame{
            img1.isHidden = true
            img2.isHidden = true
            lbl1.isHidden = true
            lbl2.isHidden = true
            lblText.text = TitleType.timeTaken.rawValue
            lblWrong.text = /time
        }
    }
    
    func gotoHome(){
        guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
        guard let VC = R.storyboard.main.homeScreenVC() else {return}
        initialNavVC.viewControllers = [VC]
        UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromLeft , animations: { () -> Void in
            UIApplication.shared.keyWindow?.rootViewController = initialNavVC
        }) { (completed) -> Void in
        }
    }
}
