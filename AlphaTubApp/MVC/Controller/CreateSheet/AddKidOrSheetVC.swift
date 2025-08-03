//
//  AddKidOrSheetVC.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import EZSwiftExtensions
import ACFloatingTextfield_Swift

class AddKidOrSheetVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var txtName: ACFloatingTextfield!
    @IBOutlet weak var btnDone: UIButton!
    
    //MARK::- PROPERTIES
    var selectedLang : String?
    var selectedSize : String?
    var finalSheetImage : UIImage?
    var dataStr : String?
    var length : Int?
    var breadth : Int?
    var arrData : [TemplateData]?
    var sheetId  : String?
    var tittle  : String?
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        txtName.placeholder = TitleType.sheetName.rawValue
        txtName.text = /self.tittle
        TFResponder.shared.addResponders([txtName])
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
    }
    
    //MARK::- BUTTON ACTIONS
    
    @IBAction func btnActionDone(_ sender: UIButton) {
        btnDone.isUserInteractionEnabled = false
        self.view.endEditing(true)
        if (txtName.text?.isEmpty ?? true) || (txtName.text?.isBlank ?? true){
            Alerts.shared.show(alert: .error, message: AlertMessage.enterSheetName.rawValue, type: .info)
            btnDone.isUserInteractionEnabled = true
            return
        }
        Utility.functions.loader()
        ez.runThisAfterDelay(seconds: 1.0){
            self.makeFinalSheet()
        }
    }
    @IBAction func btnActionCancel(_ sender: UIButton) {
        self.view.endEditing(true)
        dismissVC(completion: nil)
    }
}

//MARK::- EXTENSION
extension AddKidOrSheetVC{
    //MARK::- API
    func createSheetAPI(img : String? , img2 : String?){
        APIManager.shared.request(with: HomeEndpoint.addEditSheets(sheetId: self.sheetId, language: selectedLang, size: selectedSize, purchaseType: PurchaseType.notPurchase.rawValue, itemName: txtName.text, desc: "", price: "0", image: img, data: /dataStr , imageThumb : img2), completion: { [weak self] (res) in
            switch res{
            case .success( _):
                ez.runThisAfterDelay(seconds: 1.0, after: {
                    Alerts.shared.show(alert: .success, message: (/self?.sheetId == "") ? AlertMessage.sheetCreated.rawValue : AlertMessage.sheetUpdated.rawValue, type: .success)
                })
                self?.gotoHome()
            case .failure(let str):
                Alerts.shared.show(alert: .error, message: str, type: .info)
            }
            self?.btnDone.isUserInteractionEnabled = true
            }, isLoaderNeeded: true)
    }
    
    //MARK::- FUNCTION
    func makeFinalSheet(){
        let parentRect = CGRect(x: 0, y: 0, width: self.length ?? 1  , height: self.breadth ?? 1)
        let parentView = UIView(frame: parentRect)
        parentView.backgroundColor = UIColor.white
        for item in self.arrData ?? []{
            let childRect = CGRect(x: item.xCoordinate ?? 0, y: item.yCoordinate ?? 0, width: item.width ?? 0, height: item.height ?? 0)
            let childView = UIImageView(frame: childRect)
            childView.image = item.img ?? UIImage()
            childView.backgroundColor = UIColor.clear
            childView.clipsToBounds = true
            childView.contentMode = .scaleAspectFill
            parentView.addSubview(childView)
        }
        ez.runThisInMainThread {
            self.finalSheetImage = parentView.screenShot
            UploadImageServer.shared.uploadImage(img: self.finalSheetImage, imageOf : "item", success: { [weak self] (str) in
                self?.createSheetAPI(img : /str.last , img2 : /str.first)
                }, failure: { (str) in
                    self.btnDone.isUserInteractionEnabled = true
            })
        }
    }
    
    func gotoHome(){
        guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
        guard let VC = R.storyboard.main.homeScreenVC() else {return}
        initialNavVC.viewControllers = [VC]
        UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromRight , animations: { () -> Void in
            UIApplication.shared.keyWindow?.rootViewController = initialNavVC
        }) { (completed) -> Void in
        }
    }
}

