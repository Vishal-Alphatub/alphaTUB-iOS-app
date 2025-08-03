//
//  ChooseSizeAndLanguageVC.swift
//  AlphaTubApp
//
//  Created by OSX on 19/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import CZPicker

class ChooseSizeAndLanguageVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var lblLanguage: UILabel!
    @IBOutlet weak var lblSize: UILabel!
    @IBOutlet weak var btnDone: UIButton!
    
    //MARK::- PROPERTIES
    var type = ""
    let pickerSize = CZPickerView(headerTitle: TitleType.sheetSize.rawValue, cancelButtonTitle: TitleType.cancel.rawValue, confirmButtonTitle: TitleType.confirm.rawValue)
    let pickerLang = CZPickerView(headerTitle: TitleType.language.rawValue, cancelButtonTitle: TitleType.cancel.rawValue, confirmButtonTitle: TitleType.confirm.rawValue)
    var arrLang : [ListData] = []
    var arrSize : [ListData] = []
    var selectedSheet : String?
    var selectedLang : String?
    var data : ListData?
    
    
    //MAK::- LIFE CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTIONS
    
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    @IBAction func btnActionChooseSize(_ sender: UIButton) {
            type = TitleType.sheetSize.rawValue
            if self.arrSize.count > 0{
                self.pickerSize?.show()
            }else{
                getLangData(isLang : false)
            }
    }
    @IBAction func btnActionChooseLang(_ sender: UIButton) {
            type = TitleType.language.rawValue
            if self.arrLang.count > 0{
                self.pickerLang?.show()
            }else{
                getLangData(isLang : true)
            }
    }
    @IBAction func btnActionDone(_ sender: UIButton) {
        if selectedLang == nil || selectedSheet == nil{
            Alerts.shared.show(alert: .error, message: AlertMessage.selectLanguageAndSheet.rawValue, type: .info)
            return
        }
        guard let vc = R.storyboard.main.createSheetVC() else {return}
        vc.language = /selectedLang
        vc.size = /selectedSheet
        pushVC(vc)
    }
    
}

extension ChooseSizeAndLanguageVC{
    
    //MARK::- FUNCTIONS
    func onViewDidLoad(){
            setupPicker(picker: pickerSize)
            setupPicker(picker: pickerLang)
    }
    
    func setupPicker(picker : CZPickerView?){
        picker?.delegate = self
        picker?.dataSource = self
        picker?.confirmButtonBackgroundColor = UIColor.blue()
        picker?.confirmButtonNormalColor = UIColor.white
        picker?.needFooterView = true
        picker?.headerBackgroundColor = UIColor.blue()
        picker?.tapBackgroundToDismiss = false
        picker?.checkmarkColor = UIColor.blue()
        
    }
}

//MARK::- CZPICKER DELEGATE
extension ChooseSizeAndLanguageVC: CZPickerViewDelegate, CZPickerViewDataSource {
    
    func czpickerView(_ pickerView: CZPickerView!, imageForRow row: Int) -> UIImage! {
        return nil
    }
    
    func numberOfRows(in pickerView: CZPickerView!) -> Int {
        switch type{
        case TitleType.sheetSize.rawValue:
            return arrSize.count
        case TitleType.language.rawValue:
            return arrLang.count
        default:
            return arrLang.count
        }
    }
    
    func czpickerView(_ pickerView: CZPickerView!, titleForRow row: Int) -> String! {
        switch type{
        case TitleType.sheetSize.rawValue:
            return arrSize[row].size
        case TitleType.language.rawValue:
            return arrLang[row].langName
        default :
            return arrLang[row].langName
        }
    }
    
    func czpickerViewDidClickCancelButton(_ pickerView: CZPickerView!) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    func czpickerView(_ pickerView: CZPickerView!, didConfirmWithItemAtRow row: Int) {
        switch type{
        case TitleType.sheetSize.rawValue:
            self.selectedSheet = arrSize[row].id
            self.lblSize.text = arrSize[row].size
            
        case TitleType.language.rawValue:
            self.selectedLang = arrLang[row].id
            self.lblLanguage.text = arrLang[row].langName
            
        default :
            self.selectedLang = arrLang[row].languageId?.id
            self.lblLanguage.text = arrLang[row].langName            
        }
    }
}

//MARK::- API
extension ChooseSizeAndLanguageVC{
    func getLangData(isLang : Bool){
        APIManager.shared.request(with: HomeEndpoint.getData(flag: isLang ? ParameterType.language.rawValue : ParameterType.size.rawValue , skip: "0", limit: "0", size: nil , language : nil), completion: {[weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LanguageModel else {return}
                if isLang{
                    self?.arrLang = res.data?.lists ?? []
                    self?.pickerLang?.show()
                }else{
                    self?.arrSize = res.data?.lists ?? []
                    self?.pickerSize?.show()
                }
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }
    
}

