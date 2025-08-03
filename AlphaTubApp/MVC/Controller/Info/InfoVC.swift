//
//  InfoVC.swift
//  AlphaTubApp
//
//  Created by OSX on 13/02/18.
//  Copyright © 2018 OSX. All rights reserved.

import UIKit

class InfoVC: BaseVC {

    //MARK::- OUTLETS
    
    @IBOutlet weak var segment: UISegmentedControl!
    @IBOutlet weak var lblDesc: UILabel!
    
    var arrData = ["Under this mode the User shall record the total time taken by a player to complete placing the letters on the physical alphaTUB pegboard while playing a particular TUB Sheet." ,"Under this mode the User shall announce the displayed content of a given TUB Sheet. The player is then required to start placing back the alphabet pegs on the alphaTUB pegboard. The right or wrong action is recorded by the User. The process is repeated till all the letters have been displayed on the Mobile App.","Under this mode the User shall record the observations whenever the player places a letter correctly or wrongly on the physical alphaTUB pegboard while playing a particular TUB Sheet."]
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        lblDesc.text = arrData[segment.selectedSegmentIndex]
    }

    //MARK::- BUTTON ACTION
    @IBAction func btnActionBack(_ sender: UIButton) {
        self.dismissVC(completion: nil)
    }
    
    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        lblDesc.text = arrData[sender.selectedSegmentIndex]

    }
    
}
