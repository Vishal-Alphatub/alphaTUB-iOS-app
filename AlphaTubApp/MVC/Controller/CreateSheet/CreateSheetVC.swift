//
//  CreateSheetVC.swift
//  AlphaTubApp
//
//  Created by OSX on 09/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import Photos
import EZSwiftExtensions
import IBAnimatable

class CreateSheetVC: BaseVC  {
    
    //MARK::- OUTLETS
    
    @IBOutlet weak var viewSwipe: AnimatableView!
    @IBOutlet weak var collectionViewLayout: UPCarouselFlowLayout!
    @IBOutlet weak var collectionViewGallery: UICollectionView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var bottomConstraint: NSLayoutConstraint!
    @IBOutlet weak var btnUp: UIButton!
    @IBOutlet weak var txtAlphabetName: UITextField!
    @IBOutlet weak var heightAddAlphabetName: NSLayoutConstraint! //152
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var viewAlphabetName: UIView!
    @IBOutlet weak var btnSaveImage: UIButton!
    @IBOutlet weak var lblCreate: UILabel!
    @IBOutlet weak var btnSaveSheet: UIButton!
    @IBOutlet weak var btnCancelSheet: UIButton!
    
    //MARK::- PROPERTIES
    var isCamera = false
    var isChangeLabel = false
    var arrImages = [UIImage]()
    var language : String?
    var size : String?
    var sheetId  : String?
    var length : Int?
    var breadth : Int?
    var isSwipeUp = false
    var currentAlphabetIndex = -1
    var arrData : [TemplateData]?
    var data  : ListData?
    var isEditSheet = false
    var tittle : String?
    var collectionViewdataSourceGallery : CollectionViewDataSource?{
        didSet{
            collectionViewGallery?.dataSource = collectionViewdataSourceGallery
            collectionViewGallery?.delegate = collectionViewdataSourceGallery
        }
    }
    var collectionViewdataSource : CollectionViewDataSource?{
        didSet{
            collectionView?.dataSource = collectionViewdataSource
            collectionView?.delegate = collectionViewdataSource
        }
    }
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        btnSaveImage.isHidden = true
        txtAlphabetName.delegate = self
        onViewDidLoad()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        onViewWillAppear()
    }
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
        if !(arrImages.count > 0){
            fetchImagesFomGallery()}
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        NotificationCenter.default.removeObserver(self,name: .UIApplicationDidBecomeActive,object: nil)
    }
    
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionCamera(_ sender: UIButton) {
        isCamera = true
        self.managePageControl()
        if self.currentAlphabetIndex == -1 {return}
        swipeDown()
        CameraGalleryPickerBlock.shared.pickerImage(button: [TitleType.camera.rawValue], pickedListner: { (image, _) in
            guard let cell = self.collectionView.cellForItem(at: IndexPath.init(row: self.currentAlphabetIndex, section: 0)) as? CreateSheetCollectionCell else {return}
            if cell.imgCropper.image == nil {
                Alerts.shared.show(alert: .error, message: AlertMessage.fetchingData.rawValue, type: .info)
                return}
            cell.imgCropper.isHidden  = false
            cell.imageView.image = image
            cell.scrollView.isHidden = false
            cell.nameAlphabet.isUserInteractionEnabled = false
            cell.imgCropper.contentMode = .scaleToFill
            cell.scrollView.showsVerticalScrollIndicator = false
            cell.scrollView.showsHorizontalScrollIndicator = false
            self.editAlphabetName(isShow : true)
            
        }) {return}
    }
    @IBAction func btnActionCross(_ sender: UIButton) {
        if self.arrData?.count == 0 {
            popVC()
            return
        }
        showCustomAlert(title: TitleType.alert.rawValue, desc: AlertMessage.leaveSheet.rawValue, buttons: [TitleType.leave.rawValue , TitleType.cancel.rawValue]) {
            self.popVC()
        }
    }
    
    @IBAction func btnActionCreateSheet(_ sender: UIButton) {
        if self.arrData?.count == 0 {
            Alerts.shared.show(alert: .error, message: AlertMessage.noTemplates.rawValue, type: .info)
            return
        }
        if checkDownload(){
            Alerts.shared.show(alert: .error, message: AlertMessage.fetchingData.rawValue, type: .info)
            return
        }
        guard let vc = R.storyboard.main.addKidOrSheetVC() else{return}
        vc.sheetId = self.sheetId
        vc.selectedLang = /self.language
        vc.selectedSize = /self.size
        vc.dataStr = composeArrayDict()
        vc.arrData = self.arrData ?? []
        vc.length = self.length
        vc.breadth = self.breadth
        vc.tittle = /self.tittle
        self.present(vc, animated: true)
    }
    
    @IBAction func btnActionUpDown(_ sender: UIButton) {
        isSwipeUp ? swipeDown() : swipeUp()
    }
    @IBAction func btnActionPickName(_ sender: UIButton) {
        self.view.endEditing(true)
        saveImage()
    }
    @IBAction func btnActionRetryName(_ sender: UIButton) {
        guard let cell = collectionView.cellForItem(at: IndexPath.init(row: currentAlphabetIndex, section: 0)) as? CreateSheetCollectionCell else{return}
        cell.imgCropper.isHidden  = true
        cell.nameAlphabet.isUserInteractionEnabled = true
        cell.imageView.image = nil
        cell.scrollView.isHidden = true
        cell.imgSnapShot.kf.indicatorType = .activity
        cell.imgSnapShot.kf.setImage(with: URL(string : /self.arrData?[currentAlphabetIndex].image))
        self.editAlphabetName(isShow : false)
        self.view.endEditing(true)
        return
    }
    @IBAction func btnActionSaveImage(_ sender: UIButton) {
    }
}


//MARK::- FUNCTIONS
extension CreateSheetVC : EFImageViewZoomDelegate{
    
    func onViewWillAppear(){
        NotificationCenter.default.addObserver(self,selector: #selector(applicationDidBecomeActive),name: .UIApplicationDidBecomeActive, object: nil)
        if isCamera {
            UIDevice.current.setValue(UIInterfaceOrientation.landscapeRight.rawValue, forKey: "orientation")
            isCamera = false
        }
    }
    
    func onViewDidLoad(){
        swipeDown()
        configureCollectionViewGallery()
        configureCollectionView()
        //fetchImagesFomGallery()
        let swipeGesture1 = UISwipeGestureRecognizer(target: self, action: #selector(self.swipeDown))
        swipeGesture1.direction = .down
        btnUp?.addGestureRecognizer(swipeGesture1)
        let swipeGesture2 = UISwipeGestureRecognizer(target: self, action: #selector(self.swipeUp))
        swipeGesture2.direction = .up
        btnUp?.addGestureRecognizer(swipeGesture2)
        let swipeGesture3 = UISwipeGestureRecognizer(target: self, action: #selector(self.swipeDown))
        swipeGesture3.direction = .down
        viewSwipe?.addGestureRecognizer(swipeGesture3)
        let swipeGesture4 = UISwipeGestureRecognizer(target: self, action: #selector(self.swipeUp))
        swipeGesture4.direction = .up
        viewSwipe?.addGestureRecognizer(swipeGesture4)

        if isEditSheet{
            getEditTemplates()
        }else{
            getTemplates()
        }
    }
    
    func checkDownload() -> Bool{
        for item in self.arrData ?? []{
            if item.img == nil{
                return true
            }
        }
        return false
    }
    func saveImage(){
        let text = txtAlphabetName.text?.trimmed()
        if text?.countofWords == 0{
            Alerts.shared.show(alert: .error, message: AlertMessage.enterAlphabet.rawValue, type: .info)
            return
        }
//        if text?.first?.uppercased != self.arrData?[currentAlphabetIndex].alphabet?.first?.uppercased{
//            Alerts.shared.show(alert: .error, message: AlertMessage.validCharacter.rawValue, type: .info)
//            return
//        }
        if isChangeLabel{
            editNameOnly()
            return
        }
        guard let cell = collectionView.cellForItem(at: IndexPath.init(row: currentAlphabetIndex, section: 0)) as? CreateSheetCollectionCell else{return}
        let img = cell.viewSS.captureScreenshot()

        UploadImageServer.shared.uploadImage(img: img,imageOf : "alphabet"  , success: { [weak self] (str) in
            self?.arrData?[(self?.currentAlphabetIndex ?? 0) ].img = img
            self?.arrData?[(self?.currentAlphabetIndex) ?? 0].image = /str.first
            cell.imgCropper.isHidden  = true
            cell.imgSnapShot.image = img
            cell.scrollView.isHidden = true//
            cell.nameAlphabet.text = text
            cell.nameAlphabet.isUserInteractionEnabled = true
            self?.arrData?[self?.currentAlphabetIndex ?? 0].word = text
            self?.arrData?[self?.currentAlphabetIndex ?? 0].isEdit = true
            self?.collectionViewdataSource?.items = self?.arrData
            self?.editAlphabetName(isShow : false)
            self?.view.endEditing(true)
            }, failure: {
                (_) in
        })
    }

}



