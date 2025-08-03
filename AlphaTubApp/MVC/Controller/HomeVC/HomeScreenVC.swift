//  HomeScreenVC.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import IBAnimatable
import EZSwiftExtensions
import Hero

class HomeScreenVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var btnProfile: AnimatableButton!
    @IBOutlet weak var collectionViewKid: UICollectionView!
    @IBOutlet weak var imgProfile: AnimatableImageView!
    @IBOutlet weak var collectionViewLastPlayed: UICollectionView!
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var lblNoPlayer: UILabel!
    
    //MARK::- PROPERTIES
    var arrDataKid : [KidData]?
    var isFirst = true
    var collectionViewDataSourceKid : CollectionViewDataSource?{
        didSet{
            collectionViewKid?.dataSource = collectionViewDataSourceKid
            collectionViewKid?.delegate = collectionViewDataSourceKid
        }
    }
    var arrDataLast : [LastPlayed]?
    var collectionViewDataSourceLast : CollectionViewDataSource?{
        didSet{
            collectionViewLastPlayed?.dataSource = collectionViewDataSourceLast
            collectionViewLastPlayed?.delegate = collectionViewDataSourceLast
        }
    }
    
    //MARK::- LIFE CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.imgProfile.kf.setImage(with: URL(string : /UserSingleton.shared.loggedInUser?.userDetails?.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil, completionHandler: nil)
        onViewWillAppear()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionProfile(_ sender: AnimatableButton) {
        guard let vc = R.storyboard.main.profileVC() else{return}
        self.pushVC(vc)
    }
    @IBAction func btnActionSheets(_ sender: AnimatableButton) {
        guard let vc = R.storyboard.main.mySheetsVC() else {return}
        self.pushVC(vc)
    }
    @IBAction func btnActionCart(_ sender: AnimatableButton) {
        guard let vc = R.storyboard.main.storeVC() else {return}
        self.pushVC(vc)
    }
    @IBAction func btnActionPlay(_ sender: AnimatableButton) {
        guard let user = UserSingleton.shared.loggedInUser else {return}  
        if user.playerDetails?.isEmpty ?? true{
            Alerts.shared.show(alert: .error, message: AlertMessage.addKidFirst.rawValue, type: .info)
            return}
        guard let vc = R.storyboard.main.pickKidAndSheetVC() else {return}
        self.pushVC(vc)
    }
}

//MARK::- FUNCTIONS
extension HomeScreenVC{
    func onViewDidLoad(){
        imgProfile.heroID = "!@#$%"
        let nib = R.nib.sheetCollectionCell()
        collectionViewLastPlayed.register(nib, forCellWithReuseIdentifier: CellIdentifiers.SheetCollectionCell.rawValue)
        configureCollectionViewLast()
        configureCollectionViewKid()
    }
    func onViewWillAppear(){
        collectionViewLastPlayed.isUserInteractionEnabled = true
        getProfileData()
    }
    func didSelectFuncKid(index : Int){
        if index == 0{
            guard let vc = R.storyboard.main.addEditKidVC() else{return}
            vc.isEdit = false
            vc.delegate = self
            pushVC(vc)
        }else{
            guard let vc = R.storyboard.main.kidSheetVC() else{return}
            vc.kidData = self.arrDataKid?[index]
            vc.hero = index.description + "kidhome"
            pushVC(vc)
        }
    }
    func didSelectFuncLast(index : Int){
        collectionViewLastPlayed.isUserInteractionEnabled = false
        getSheetDetails(index : index)
    }
}



//MARK::- CONFIGURE COLLECTIONVIEW
extension HomeScreenVC {
    func configureCollectionViewKid(){
        let width = UIScreen.main.bounds.width / 6
        collectionViewDataSourceKid = CollectionViewDataSource(items: arrDataKid  , collectionView: collectionViewKid, cellIdentifier: CellIdentifiers.KidsCollectionCell.rawValue, headerIdentifier: "", cellHeight: 81, cellWidth: (width  )  , cellSpacing: 0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? KidsCollectionCell
            if indexpath.item == 0{
                cell?.configureAddKid()
                cell?.img.heroID = nil
            }else{
                cell?.configureCell(data : item)
                cell?.img.heroID = indexpath.item.description + "kidhome"
            }
            
        }, aRowSelectedListener: { (indexPath) in
            self.didSelectFuncKid(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewListener: { (UIScrollView) in
            
        })
        collectionViewKid?.reloadData()
    }
    
    func configureCollectionViewLast(){
        let width = UIScreen.main.bounds.width / 6
        collectionViewDataSourceLast = CollectionViewDataSource(items: arrDataLast , collectionView: collectionViewLastPlayed, cellIdentifier: CellIdentifiers.SheetCollectionCell.rawValue, headerIdentifier: "", cellHeight: 81, cellWidth: (width  )  , cellSpacing: 0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? SheetCollectionCell
            cell?.heightName.constant = 0
            guard let item = item as? LastPlayed else {return}
            cell?.setData(item : item)
            cell?.img.heroID = indexpath.item.description + "home"
            
        }, aRowSelectedListener: { (indexPath) in
            self.didSelectFuncLast(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewListener: {  (UIScrollView) in
            
        })
        collectionViewKid?.reloadData()
    }
}

//MARK::- API
extension HomeScreenVC{
    func getProfileData(){
        guard let version = ez.appVersion else{return}
        APIManager.shared.request(with: LoginEndpoint.accessTokenLogin(role: Role.roleParent.rawValue, deviceType: DeviceConstants.deviceType.rawValue, deviceToken: DeviceConstants.deviceToken.rawValue, appVersion: version, skip: "0", limit: "0"), completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LoginModel else{return}
                UserSingleton.shared.loggedInUser = res.data
                self?.isFirst = false
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            self?.arrDataKid = UserSingleton.shared.loggedInUser?.playerDetails
            // for add button cell extra item
            self?.arrDataKid?.insert((KidData.init()!), at: 0)
            self?.arrDataLast = UserSingleton.shared.loggedInUser?.lastPlayed
            self?.collectionViewDataSourceKid?.items = self?.arrDataKid
            self?.collectionViewKid.reloadData()
            self?.collectionViewDataSourceLast?.items = self?.arrDataLast
            self?.collectionViewLastPlayed.reloadData()
            self?.lblNoData.isHidden = ((self?.arrDataLast?.count ?? 0) > 0)
            self?.lblNoPlayer.isHidden = ((self?.arrDataKid?.count ?? 0) > 0)
            
            
            }, isLoaderNeeded: isFirst)
    }
    
    func getSheetDetails(index : Int){
        APIManager.shared.request(with: HomeEndpoint.getSheetDetails(id: /self.arrDataLast?[index].itemId?.id), completion: {(res) in
            switch res{
            case .success(let res):
                guard let res = res as? LanguageModel else {return}
                //                guard let vc = R.storyboard.main.sheetPreviewVC() else {return}
                //                vc.data = res.data?.list?.first
                //                vc.sheetId = res.data?.list?.first?.id
                //                vc.isEditable = res.data?.list?.first?.purchasetype == 0
                //                vc.hero = index.description + "home"
                //                self.pushVC(vc)
                guard let vc = R.storyboard.main.pickKidAndSheetVC() else {return}
                vc.isSheetSelected = true
                vc.sheetId = res.data?.list?.first?.id
                vc.data = res.data?.list?.first
                vc.hero = index.description + "home"
                self.pushVC(vc)
                
            case .failure(let msg):
                self.collectionViewLastPlayed.isUserInteractionEnabled = true
                
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
        }, isLoaderNeeded: true)
        
    }
}

//MARK::- DELEGATE FUNCTION
extension HomeScreenVC : AddEditDelegate{
    func kidRefresh() {
    }
}

