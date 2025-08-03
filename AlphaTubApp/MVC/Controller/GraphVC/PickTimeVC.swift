//
//  PickTimeVC.swift
//  AlphaTubApp
//
//  Created by OSX on 03/01/18.
//  Copyright © 2018 OSX. All rights reserved.

import UIKit
import  IBAnimatable
protocol TimePick{
    func pickedTime(startDate : Date , endDate : Date)
}

class PickTimeVC: BaseVC {

    //MARK::- OUTLETS
    @IBOutlet weak var lblStart: AnimatableLabel!
    @IBOutlet weak var lblEnd: AnimatableLabel!
    
    //MARK::- PROPERTIES
    var delegate : TimePick?
    var datePicker = MIDatePicker.getFromNib()
    var dateFormatter = DateFormatter()
    var isStart = false
    var start : Date?
    var end : Date?
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        dateFormatter.dateFormat = "MMM d, yyyy"
        lblStart.text = dateFormatter.string(from: start ?? Date())
        lblEnd.text = dateFormatter.string(from: end ?? Date())
        setupDatePicker()

    }

    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionStart(_ sender: UIButton) {
        isStart = true
        datePicker.show(inVC: self)
    }
    @IBAction func btnActionEnd(_ sender: UIButton) {
        isStart = false
        datePicker.show(inVC: self)
    }

    @IBAction func btnActionBack(_ sender: UIButton) {
        guard let start = start else{return}
        guard let end = end else {return}
        if start.day == end.day && start.month == end.month && start.year == end.year{
            delegate?.pickedTime(startDate: self.start ?? Date(), endDate: self.end ?? Date())
            dismissVC(completion: nil)
        }
        else if start > Date() || end > Date() || start > end {
            Alerts.shared.show(alert: .error, message: AlertMessage.enterValidDate.rawValue, type: .info)
        }else{
            delegate?.pickedTime(startDate: self.start ?? Date(), endDate: self.end ?? Date())
            dismissVC(completion: nil)}
    }
    
    //MARK::- FUNCTION
    func setupDatePicker() {
        datePicker.delegate = self
        let previousYear = Calendar.current.date(byAdding: .month, value: -4, to: Date())
        datePicker.config.animationDuration = 0.25
        datePicker.config.cancelButtonTitle = TitleType.cancel.rawValue
        datePicker.config.confirmButtonTitle = TitleType.confirm.rawValue
        datePicker.config.contentBackgroundColor = UIColor(red: 253/255.0, green: 253/255.0, blue: 253/255.0, alpha: 1)
        datePicker.config.headerBackgroundColor = UIColor(red: 244/255.0, green: 244/255.0, blue: 244/255.0, alpha: 1)
        datePicker.config.confirmButtonColor = UIColor.blue()
        datePicker.config.cancelButtonColor = UIColor.blue()
        datePicker.config.minDate = previousYear
    }
}

//MARK::- DATEPICKER DELEGATE
extension PickTimeVC  : MIDatePickerDelegate{
    func miDatePicker(_ amDatePicker: MIDatePicker, didSelect date: Date) {
        if isStart{
            lblStart.text = dateFormatter.string(from: date)
            start = date
        }else{
            lblEnd.text = dateFormatter.string(from: date)
            end = date
        }
    }
    func miDatePickerDidCancelSelection(_ amDatePicker: MIDatePicker) {
    }
}
