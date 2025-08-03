//
//  PickKidAndSheetVC.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import IBAnimatable
import CZPicker
import EZSwiftExtensions


class PickKidAndSheetVC: BaseVC {
    
    ///MARK::- OUTLETS
    @IBOutlet weak var collectionViewSheet: UICollectionView!
    @IBOutlet weak var collectionViewKid: UICollectionView!
    @IBOutlet weak var lblPlayText: UILabel!
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var viewForGameType: UIView!
    
    
    //MARK::- PROPERTIES
    let picker = CZPickerView(headerTitle: TitleType.selectDuration.rawValue, cancelButtonTitle: TitleType.cancel.rawValue, confirmButtonTitle: TitleType.confirm.rawValue)
    var arrTime = [ "6" , "8" , "10" , "12" , "14" , "16"]
    var hero : String?
    var kidArr = [KidData]()
    var sheetArr = [ListData]()
    var selectedKid = -1
    var isSheetSelected = false
    var sheetId  : String?
    var data : ListData?
    var collectionViewdataSourceKid : CollectionViewDataSource?{
        didSet{
            collectionViewKid?.dataSource = collectionViewdataSourceKid
            collectionViewKid?.delegate = collectionViewdataSourceKid
        }
    }
    var collectionViewdataSourceSheet : CollectionViewDataSource?{
        didSet{
            collectionViewSheet?.dataSource = collectionViewdataSourceSheet
            collectionViewSheet?.delegate = collectionViewdataSourceSheet
        }
    }
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPicker(picker: picker)
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func btnActionPlay(_ sender: UIButton) {
        guard let vc = R.storyboard.main.gameTypeVC() else {return}
        vc.sheetId = self.sheetId
        vc.playerId = UserSingleton.shared.loggedInUser?.playerDetails?[selectedKid]
        vc.data = self.data
        pushVC(vc)
    }
    
    @IBAction func btnActionTimePlay(_ sender: UIButton) {
        startGame(val: GameType.timePlay.rawValue)
        
        
    }
    @IBAction func btnActionValuePlay(_ sender: UIButton) {
        startGame(val: GameType.valuePlay.rawValue)
    }
    @IBAction func btnActionSoundPlay(_ sender: UIButton) {
        picker?.show()
        //show Picker to select time seconds range
    }
    
    
    
}

//MARK::- FUNCTIONS
extension PickKidAndSheetVC{
    func onViewDidLoad(){
        configureCollectionViewKid()
        configureCollectionViewSheet()
        if isSheetSelected{
            lblPlayText.text = "Pick Game Type"
            lblPlayText.isHidden = false
            btnNext.isHidden = true
            viewForGameType.isHidden = false
        }else{
            getSheets()
            lblPlayText.isHidden = false
            btnNext.isHidden = true
            viewForGameType.isHidden = true
        }
        getKids()
    }
    func getKids(){
        guard  let user = UserSingleton.shared.loggedInUser else {return}
        self.kidArr = user.playerDetails ?? []
        selectedKid = 0
        self.collectionViewdataSourceKid?.items = self.kidArr
        self.collectionViewKid.reloadData()
    }
    
    func startGame(val : String){
        guard let vc = R.storyboard.main.sheetBoardVC() else {return}
        vc.gameType = val
        vc.player = UserSingleton.shared.loggedInUser?.playerDetails?[selectedKid]
        vc.sheetId = self.sheetId
        vc.data = self.data
        pushVC(vc)
    }
}

//MARK::- CONFIGURE COLLECTIONVIEW
extension PickKidAndSheetVC {
    func configureCollectionViewKid(){
        
        let width = (UIScreen.main.bounds.width) / 4
        collectionViewdataSourceKid = CollectionViewDataSource(items: kidArr  , collectionView: collectionViewKid, cellIdentifier: CellIdentifiers.ChooseKidCollectionCell.rawValue, headerIdentifier: "", cellHeight: 56, cellWidth: (width  )  , cellSpacing: 0, isCenter : true, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? ChooseKidCollectionCell
            guard let item = item as? KidData else {return}
            cell?.configureCell(data: item , index : indexpath.item , selectedIndex : self.selectedKid)
            
        }, aRowSelectedListener: { (indexPath) in
            self.didSelectFuncKid(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewListener: {  (UIScrollView) in
            
        })
        collectionViewKid?.reloadData()
    }
    
    func didSelectFuncKid(index : Int){
        selectedKid = index
        collectionViewKid.reloadData()
    }
    
    func configureCollectionViewSheet(){
        let width = (UIScreen.main.bounds.width - 40 ) / 4
        collectionViewdataSourceSheet = CollectionViewDataSource(items: sheetArr as Array<AnyObject> , collectionView: collectionViewSheet, cellIdentifier: CellIdentifiers.ChooseSheetCollectionCell.rawValue, headerIdentifier: "", cellHeight: 128, cellWidth: (width  )  , cellSpacing: 0 ,  configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? ChooseSheetCollectionCell
            guard let item = item as? ListData else {return}
            cell?.configureSheetData(item : item , index : indexpath.item)
            
        }, aRowSelectedListener: { (indexPath) in
            self.didSelectFuncSheet(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewListener: { [weak self] (UIScrollView) in
        })
        collectionViewSheet?.reloadData()
    }
    
    func didSelectFuncSheet(index : Int){
        self.sheetId = sheetArr[index].id
        self.data = sheetArr[index]
        guard let vc = R.storyboard.main.gameTypeVC() else {return}
        vc.sheetId = self.sheetId
        vc.playerId = UserSingleton.shared.loggedInUser?.playerDetails?[selectedKid]
        vc.data = self.data
        pushVC(vc)
    }
}

//MARK::- API
extension PickKidAndSheetVC{
    func getSheets(){
        APIManager.shared.request(with: HomeEndpoint.getSheets( flag: SheetType.all.rawValue, skip: "0", limit: "0", id: nil), completion: { [weak self] (response) in
            switch response{
            case .success(let res):
                guard let res = res as? LanguageModel else {return}
                self?.sheetArr = (res.data?.list) ?? []
                self?.collectionViewdataSourceSheet?.items = self?.sheetArr
                self?.collectionViewSheet.reloadData()
                self?.lblNoData.isHidden = (self?.sheetArr.count != 0)
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }
    
    
}


//MARK::- CZPICKER SETUP/DELEGATE
extension PickKidAndSheetVC: CZPickerViewDelegate, CZPickerViewDataSource {
    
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
        vc.isSoundPlay = true
        print(self.data)

        vc.player = UserSingleton.shared.loggedInUser?.playerDetails?[selectedKid]
        vc.data = self.data
        vc.lang = self.data?.language?.langCode ?? "en-US"
        vc.timerVal = selected.toInt() ?? 0
        pushVC(vc)
    }
}


