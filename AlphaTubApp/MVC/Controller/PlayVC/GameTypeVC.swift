//
//  GameTypeVC.swift
//  AlphaTubApp
//
//  Created by OSX on 26/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import CZPicker
import EZSwiftExtensions

class GameTypeVC: BaseVC {
    
    //MARK::- PROPERTIES
    var sheetId : String?
    var playerId : KidData?
    var data  : ListData?
    let picker = CZPickerView(headerTitle: TitleType.selectDuration.rawValue, cancelButtonTitle: TitleType.cancel.rawValue, confirmButtonTitle: TitleType.confirm.rawValue)
    var arrTime = [ "6" , "8" , "10" , "12" , "14" , "16"]
    
    //MARK::- LIFECYCLE

    override func viewDidLoad() {
        super.viewDidLoad()
        self.sheetId = /data?.id
        setupPicker(picker: picker)
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionTimePLay(_ sender: UIButton) {
        startGame(val: GameType.timePlay.rawValue)
    }
    
    @IBAction func btnActionValuePlay(_ sender: UIButton) {
        startGame(val: GameType.valuePlay.rawValue)
    }
    
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    @IBAction func btnActionSoundPlay(_ sender: UIButton) {
        picker?.show()
    }
    
    @IBAction func btnActionInfo(_ sender: UIButton) {
        guard let vc = R.storyboard.main.infoVC() else{return}
        presentVC(vc)
    }
    
    
    //MARK::- FUNCTIONS
    func startGame(val : String){
    
        guard let vc = R.storyboard.main.sheetBoardVC() else {return}
        vc.gameType = val
        vc.player = self.playerId
        vc.sheetId = self.sheetId
        vc.data = self.data
        pushVC(vc)
    }
}

//MARK::- CZPICKER SETUP/DELEGATE
extension GameTypeVC: CZPickerViewDelegate, CZPickerViewDataSource {
    func setupPicker(picker : CZPickerView?){
        picker?.delegate = self
        picker?.dataSource = self
        picker?.confirmButtonBackgroundColor = UIColor.blue()
        picker?.confirmButtonNormalColor = UIColor.white
        picker?.needFooterView = true
        picker?.headerBackgroundColor = UIColor.blue()
        picker?.tapBackgroundToDismiss = false
        picker?.checkmarkColor = UIColor.blue()
        picker?.setSelectedRows([0])
    }
    
    func czpickerView(_ pickerView: CZPickerView!, imageForRow row: Int) -> UIImage! {
        return nil}
    func numberOfRows(in pickerView: CZPickerView!) -> Int {
        return arrTime.count}
    func czpickerView(_ pickerView: CZPickerView!, titleForRow row: Int) -> String! {
        return arrTime[row]}
    func czpickerViewDidClickCancelButton(_ pickerView: CZPickerView!) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)}
    func czpickerView(_ pickerView: CZPickerView!, didConfirmWithItemAtRow row: Int) {
        UIApplication.shared.beginIgnoringInteractionEvents()
        ez.runThisAfterDelay(seconds : 1){
            UIApplication.shared.endIgnoringInteractionEvents()
        }
        let selected = arrTime[row]
        guard let vc = R.storyboard.main.playAlphabetVC() else {return}
        print(self.data)

        vc.isSoundPlay = true
        vc.player = self.playerId
        vc.lang = self.data?.language?.langCode ?? "en-US"

        vc.data = self.data
        vc.timerVal = selected.toInt() ?? 0
        pushVC(vc)
    }
}




