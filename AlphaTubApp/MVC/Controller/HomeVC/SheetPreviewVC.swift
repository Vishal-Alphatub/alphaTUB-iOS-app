//
//  SheetPreviewVC.swift
//  AlphaTubApp
//
//  Created by OSX on 28/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import IBAnimatable
import PDFKit
import Hero
import Optik

class SheetPreviewVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var imgSheet: AnimatableImageView!
    @IBOutlet weak var lblSheetName: UILabel!
    @IBOutlet weak var btnEdit: AnimatableButton!
    @IBOutlet weak var heightBtnEdit: NSLayoutConstraint!
    
    //MARK::- PROPERTIES
    var hero : String?
    var sheetId : String?
    var data : ListData?
    var isEditable = false
    var img : UIImage?
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionPlay(_ sender: UIButton) {
        guard let user = UserSingleton.shared.loggedInUser else {return}
        if (user.playerDetails?.count ?? 0) == 0{
            Alerts.shared.show(alert: .error, message: AlertMessage.addKidFirst.rawValue, type: .info)
            return
        }
        guard let vc = R.storyboard.main.pickKidAndSheetVC() else {return}
        vc.isSheetSelected = true
        vc.sheetId = self.data?.id
        vc.data = self.data
        vc.hero = self.hero
        pushVC(vc)
    }
    
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func btnActionPDF(_ sender: UIButton) {
        if self.img == nil{
            Alerts.shared.show(alert: .error, message: AlertMessage.unableToFetchSheet.rawValue, type: .info)
            return}
        printSheet()
    }
    
    @IBAction func btnActionEdit(_ sender: UIButton) {
        if self.data?.purchasetype == 0{
            editSheet()
        }else{
            goForEdit()}
    }
    
    @IBAction func btnActionDownloadImage(_ sender: UIButton) {
        SDPhotosHelper.createAlbum(withTitle: "AlphaTub") { (isCreated, error) in
        }
        if let image = self.img {
            SDPhotosHelper.addNewImage(image, toAlbum: "AlphaTub", onSuccess: { (success) in
                print(success)
                Alerts.shared.show(alert: .success, message: AlertMessage.savedSuccess.rawValue, type: .success)
            }, onFailure: { (error) in
                print(/error?.localizedDescription)
            })
        }
    }

    
    @IBAction func btnActionSheetZoom(_ sender: UIButton) {
        let imageDownLoader = KFImageDownLoader()
        var imageURLs = [URL]()
        guard let img = URL(string : /data?.image?.new) else {return}
        imageURLs.append(img)
        let destVC = Optik.imageViewer(withURLs: imageURLs, initialImageDisplayIndex: 0, imageDownloader: imageDownLoader, activityIndicatorColor: .white, dismissButtonImage: #imageLiteral(resourceName: "ic_cancle_circle"), dismissButtonPosition: .topTrailing)
        destVC.view.heroID = hero
        destVC.isHeroEnabled = true
        self.presentVC(destVC)
    }
}

//MARK::- FUNCTIONS
extension SheetPreviewVC{
    func onViewDidLoad(){
        imgSheet.heroID = hero
        btnEdit.isHidden = !isEditable
        heightBtnEdit.constant = isEditable ? 48 : 0
        lblSheetName.text = data?.itemName
        imgSheet.kf.setImage(with: URL(string : /data?.image?.new), placeholder: #imageLiteral(resourceName: "img_placeholder"), options: nil, progressBlock: nil) { (img, _, _, _) in
            self.img = img
        }
    }
    
    func printSheet(){
        let childRect = CGRect(x:  0, y:  0, width: data?.sizeId?.length ?? 0, height: data?.sizeId?.breadth ?? 0)
        let childView = UIImageView(frame: childRect)
        childView.contentMode = .scaleAspectFit
        childView.image = self.img ?? UIImage()
        let imgData = UIImageJPEGRepresentation(childView.image ?? UIImage(), 5.0)
        let printInfo = UIPrintInfo.printInfo()
        printInfo.outputType = .photo
        printInfo.jobName = "sheet"
        let printController = UIPrintInteractionController.shared
        
        printController.printInfo = printInfo
        printController.printingItem = imgData
        printController.present(animated: true, completionHandler: nil)
        //printController.present(from: printItemsView1.frame, in: view, animated: true, completionHandler: nil)
    }
    func editSheet(){
        Utility.functions.showActionSheetWithStringButtons(buttons: [TitleType.edit.rawValue , TitleType.remove.rawValue]) { (str) in
            if str == TitleType.edit.rawValue{
               self.goForEdit()
            }else if str == "cancel"{
                
            }else{
                self.deleteSheet()
            }
        }
    }
    func goForEdit(){
        guard let vc = R.storyboard.main.createSheetVC() else {return }
        vc.isEditSheet = true
        vc.data = self.data
        self.pushVC(vc)
    }
}

//MARK::- API
extension SheetPreviewVC{
    func deleteSheet(){
        guard let user = UserSingleton.shared.loggedInUser else {return}
        APIManager.shared.request(with: HomeEndpoint.deleteData(flag: FlagType.sheet.rawValue, id: /self.data?.id), completion: { [weak self] (res) in
            switch res{
            case .success(_):
                Alerts.shared.show(alert: .success, message: AlertMessage.sheetDeleted.rawValue, type: .success)
                self?.popVC()
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
        
    }
    
}

