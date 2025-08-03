//
//  ProfileVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import ACFloatingTextfield_Swift
import EZSwiftExtensions
import IBAnimatable
import Optik

class ProfileVC: BaseVC {
    
    //MAARK::- OUTLETS
    @IBOutlet weak var txtName: ACFloatingTextfield!
    @IBOutlet weak var txtEmail: ACFloatingTextfield!
    @IBOutlet weak var btnChangeEmail: UIButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var btnChangeImage: UIButton!
    @IBOutlet weak var img: AnimatableImageView!
    @IBOutlet weak var btnChangePassword: UIButton!
    
    //MARK::- PROPERTIES
    var tableViewDataSource : TableViewCustomDatasource?
    var arrData : [KidData]?
    var imgParent : UIImage?
    var isCamera = false
    var hero = "!@#$%"
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        TFResponder.shared.addResponders([txtName , txtEmail])
        if UIDevice.current.orientation.isPortrait {
            UIDevice.current.setValue(UIInterfaceOrientation.landscapeRight.rawValue, forKey: "orientation")
            isCamera = false
        }
    }
    
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionChangePassword(_ sender: UIButton) {
        guard let vc = R.storyboard.main.changePasswordVC() else{return}
        pushVC(vc)
    }
    @IBAction func btnActionLogOut(_ sender: UIButton) {
        self.view.endEditing(true)
        logoutAlert()
    }
    @IBAction func btnActionChangeEmail(_ sender: UIButton) {
        if btnChangeEmail.isSelected{
            editProfile()
        }else{
            btnChangeEmail.isSelected.toggle()
            editingStatus(val : btnChangeEmail.isSelected)
        }
    }
    @IBAction func btnActionEditImage(_ sender: UIButton) {
        isCamera = true
        CameraGalleryPickerBlock.shared.pickerImage(button: [TitleType.camera.rawValue , TitleType.gallery.rawValue], pickedListner: { (img, _) in
            self.img.image = img
            self.imgParent = img
            
        }) {   
            return}
    }
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    @IBAction func btnActionAddKid(_ sender: UIButton) {
        guard let vc = R.storyboard.main.addEditKidVC() else {return}
        vc.delegate = self
        vc.isEdit = false
        pushVC(vc)
    }
}

extension ProfileVC{
    //MARK::- FUNCTIONS
    func onViewDidLoad(){
        guard let user = UserSingleton.shared.loggedInUser else {return}
        configureTableView()
        img.heroID = hero
        txtName.text = /user.userDetails?.name
        txtEmail.text = /user.userDetails?.email
        img.kf.setImage(with: URL.init(string: /user.userDetails?.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil) { (img, _, _, _) in
            self.imgParent = img}
        editingStatus(val: false)
        self.setProfile()
    }
    
    func logoutAlert(){
        showCustomAlert(title: TitleType.logout.rawValue, desc: TitleType.logoutMsg.rawValue, buttons: [TitleType.logout.rawValue , TitleType.cancel.rawValue]) {
            self.logoutAPI()
        }
    }
    func editingStatus(val : Bool){
        guard let user = UserSingleton.shared.loggedInUser else {return}
        txtEmail.isUserInteractionEnabled = val
        txtName.isUserInteractionEnabled = val
        btnChangeImage.isHidden = !val
        if val{
            txtEmail.isUserInteractionEnabled = /user.userDetails?.registeredBy?.description != "2"}
        txtEmail.placeHolderColor = txtEmail.isUserInteractionEnabled ?  UIColor.blue() : UIColor.lightGray
        txtName.placeHolderColor = val ?  UIColor.blue() : UIColor.lightGray
        txtEmail.lineColor = txtEmail.isUserInteractionEnabled ?  UIColor.blue() : UIColor.lightGray
        txtName.lineColor = val ?  UIColor.blue() : UIColor.lightGray
    }
    
    func editProfile(){
        if "".signUp(name: txtName.text, email: txtEmail.text, password: nil){
            editProfileAPI()
        }
    }
    func setProfile(){
        guard let user = UserSingleton.shared.loggedInUser else  {return}
        self.tableViewDataSource?.items = user.playerDetails
        self.arrData = user.playerDetails ?? []
        self.tableView.reloadData()
        self.btnChangePassword.isHidden = /user.userDetails?.registeredBy?.description == "2"
        let tapGesture2: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(ProfileVC.tapImage))
        img.addGestureRecognizer(tapGesture2)
    }
    func tapImage(){
        if !btnChangeImage.isHidden{
            return
        }
        let imageDownLoader = KFImageDownLoader()
        var imageURLs = [URL]()
        guard let img = URL(string : /UserSingleton.shared.loggedInUser?.userDetails?.profilePic?.original) else {return}
        imageURLs.append(img)
        let destVC = Optik.imageViewer(withURLs: imageURLs, initialImageDisplayIndex: 0, imageDownloader: imageDownLoader, activityIndicatorColor: .white, dismissButtonImage: #imageLiteral(resourceName: "ic_cancle_circle"), dismissButtonPosition: .topTrailing)
        destVC.view.heroID = hero
        destVC.isHeroEnabled = true
        self.presentVC(destVC)
    }
}


//MARK::- DELEGATE FUNCTION
extension ProfileVC : KidDelegate , AddEditDelegate{
    func editKid(index : Int){
        Utility.functions.showActionSheetWithStringButtons(buttons: [TitleType.edit.rawValue , TitleType.remove.rawValue]) { (str) in
            if str == TitleType.edit.rawValue{
                guard let vc = R.storyboard.main.addEditKidVC() else {return}
                vc.delegate = self
                vc.playerId = self.arrData?[index].id
                vc.kiddata = self.arrData?[index]
                vc.isEdit = true
                vc.hero = index.description + "kid"
                self.pushVC(vc)
            }else if str == "cancel"{
                
            }
            
            else{
                self.deleteKid(index : index)
            }
        }
    }
    func kidRefresh(){
        accessTokenAPI()
    }
}
extension ProfileVC{
    //MARK::- TABLEVIEW CONFIGURE
    func configureTableView(){
        tableViewDataSource = TableViewCustomDatasource(items: arrData , height: UITableViewAutomaticDimension, estimatedHeight: 64.0, tableView: tableView, cellIdentifier: CellIdentifiers.KidsNameCell.rawValue, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? KidsNameCell
            guard let item = item as? KidData else {return}
            cell?.configureCell(data : item , index : indexpath.row)
            cell?.imgProfile.heroID = indexpath.row.description + "kid"
            cell?.delegate = self
        }, aRowSelectedListener: { (indexpath) in
            guard let vc = R.storyboard.main.kidSheetVC() else {return}
            vc.hero =  indexpath.row.description + "kid"
            vc.kidData = self.arrData?[indexpath.row]
            self.pushVC(vc)
            
        }, willDisplayCell: { (indexpath) in
        })
        tableView?.delegate = tableViewDataSource
        tableView?.dataSource = tableViewDataSource
        tableView?.reloadData()
    }
}

