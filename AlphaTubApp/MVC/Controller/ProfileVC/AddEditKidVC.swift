//
//  AddEditKidVC.swift
//  AlphaTubApp
//
//  Created by OSX on 11/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import ACFloatingTextfield_Swift
import IBAnimatable
import CZPicker
import Alamofire

//MARK::-  PROTOCOL
protocol AddEditDelegate{
    func kidRefresh()
}

class AddEditKidVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var txtDOB: ACFloatingTextfield!
    @IBOutlet weak var imgProfile: AnimatableImageView!
    @IBOutlet weak var txtName: ACFloatingTextfield!
    @IBOutlet weak var txtRelation: ACFloatingTextfield!
    
    //MARK::- PROPERTIES
    var hero : String?
    let picker = CZPickerView(headerTitle: TitleType.relation.rawValue, cancelButtonTitle: TitleType.cancel.rawValue, confirmButtonTitle: TitleType.confirm.rawValue)
    var datePicker = MIDatePicker.getFromNib()
    var dateFormatter = DateFormatter()
    var dob : Double?
    var isCamera = false
    var img : UIImage?
    var isEdit = false
    var playerId : String?
    var kiddata : KidData?
    var delegate : AddEditDelegate?
    var orientation : UIDeviceOrientation?
    var arrayRelationship : [String] = []
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()

    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        onViewWillAppear()
        
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    
    @IBAction func btnActionRelation(_ sender: UIButton) {
        arrayRelationship = UserSingleton.shared.loggedInUser?.adminDefaults?.relations ?? []
        picker?.show()
    }
    
    @IBAction func btnActionSave(_ sender: UIButton) {
        self.view.endEditing(true)
        addEditKidAPI()
    }
    @IBAction func btnActionDOB(_ sender: UIButton) {
        self.view.endEditing(true)
        datePicker.show(inVC: self)
    }
    @IBAction func btnActionImage(_ sender: UIButton) {
        self.view.endEditing(true)
        isCamera = true
        CameraGalleryPickerBlock.shared.pickerImage(button: [TitleType.camera.rawValue , TitleType.gallery.rawValue], pickedListner: { [weak self] (img, _) in
            self?.img = img
            self?.imgProfile.image = img
            
        }) {
            return
        }
    }
}

//MARK::- EXTENSION
extension AddEditKidVC: MIDatePickerDelegate {
    //MARK::- FUNCTION
    
    
    func onViewDidLoad(){
        imgProfile.heroID = hero
        TFResponder.shared.addResponders([txtName])
        lblTitle.text = isEdit ? TitleType.editKid.rawValue : TitleType.addKid.rawValue
        setupDatePicker()
        if isEdit {
            setKids()
        }
    }
    func onViewWillAppear(){
        print(UIInterfaceOrientation.landscapeLeft.isLandscape)
        if UIDevice.current.orientation.isPortrait {
            UIDevice.current.setValue(UIInterfaceOrientation.landscapeRight.rawValue, forKey: "orientation")
            isCamera = false
        }
    }
    func setKids(){
        txtName.text = /kiddata?.name
        txtRelation.text = /kiddata?.relation
        txtDOB.text = /kiddata?.dob
        imgProfile.kf.setImage(with: URL.init(string: /kiddata?.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil) { (img, _, _, _) in
            self.img = img
        }
    }
    func setupPicker(picker : CZPickerView?){
        picker?.delegate = self
        picker?.dataSource = self
        picker?.confirmButtonBackgroundColor = UIColor.blue()
        picker?.confirmButtonNormalColor = UIColor.white
        picker?.needFooterView = true
        picker?.headerBackgroundColor = UIColor.blue()
    }
    
    fileprivate func setupDatePicker() {
        setupPicker(picker: picker)
        dateFormatter.dateFormat = "MM/dd/yy"
        datePicker.delegate = self
        let maxAge = Calendar.current.date(byAdding: .year, value: -30, to: Date())
        datePicker.config.minDate = maxAge
        datePicker.config.animationDuration = 0.25
        datePicker.config.cancelButtonTitle = TitleType.cancel.rawValue
        datePicker.config.confirmButtonTitle = TitleType.confirm.rawValue
        datePicker.config.contentBackgroundColor = UIColor(red: 253/255.0, green: 253/255.0, blue: 253/255.0, alpha: 1)
        datePicker.config.headerBackgroundColor = UIColor(red: 244/255.0, green: 244/255.0, blue: 244/255.0, alpha: 1)
        datePicker.config.confirmButtonColor = UIColor.blue()
        datePicker.config.cancelButtonColor = UIColor.blue()
        picker?.tapBackgroundToDismiss = false
        picker?.checkmarkColor = UIColor.blue()
    }
    
    //MARK::- DATEPICKER DELEGATE
    func miDatePickerDidCancelSelection(_ amDatePicker: MIDatePicker) {
    }
    func miDatePicker(_ amDatePicker: MIDatePicker, didSelect date: Date) {
        txtDOB?.text = dateFormatter.string(from: date)
        dob = (date.timeIntervalSince1970 * 1000)
    }
    
}

//MARK::- API
extension AddEditKidVC{
    func addEditKidAPI(){
        if "".addKid(name: /txtName.text){
            if txtDOB.text == "" || (dob ?? 0.0 > (Date().timeIntervalSince1970 * 1000)){
                Alerts.shared.show(alert: .error, message: AlertMessage.addValidDate.rawValue, type: .info)
                return
            }
            if txtRelation.text == ""{
                Alerts.shared.show(alert: .error, message: AlertMessage.chooseRelation.rawValue, type: .info)
                return
            }
            hitAPI()
        }
    }
    
    func hitAPI(){
        APIManager.shared.request(withImage: HomeEndpoint.addEditPlayers(relation: txtRelation.text, name: txtName.text?.trimmed(), dob: /txtDOB.text , id : self.playerId
            ), image: self.img, completion: { [weak self] (res) in
                switch res{
                case .success(_):
                    self?.delegate?.kidRefresh()
                    self?.popVC()
                case .failure(let msg):
                    Alerts.shared.show(alert: .error, message: msg, type: .info)
                }
            }, isLoaderNeeded: true)
    }
}

//MARK::- CZPICKER DELEGATE
extension AddEditKidVC: CZPickerViewDelegate, CZPickerViewDataSource {
    func czpickerView(_ pickerView: CZPickerView!, imageForRow row: Int) -> UIImage! {
        return nil}
    func numberOfRows(in pickerView: CZPickerView!) -> Int {
        return arrayRelationship.count}
    func czpickerView(_ pickerView: CZPickerView!, titleForRow row: Int) -> String! {
        return arrayRelationship[row]}
    func czpickerViewDidClickCancelButton(_ pickerView: CZPickerView!) {
        self.navigationController?.setNavigationBarHidden(true, animated: true)}
    func czpickerView(_ pickerView: CZPickerView!, didConfirmWithItemAtRow row: Int) {
        self.txtRelation.text = arrayRelationship[row]}
}



