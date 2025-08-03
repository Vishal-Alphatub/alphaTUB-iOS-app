//
//  Validation.swift
//  Paramount
//
//  Created by cbl24 on 15/02/17.
//  Copyright © 2017 Codebrew. All rights reserved.
//

import UIKit

enum RegEx: String {
    case email = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}" // Email
    case password = "^.{6,15}$" // Password length 6-15
    case alphabeticStringWithSpace = "^[a-zA-Z ]*$" // e.g. hello sandeep
    case alphabeticStringFirstLetterCaps = "^[A-Z]+[a-zA-Z]*$" // SandsHell
    case phoneNo = "[0-9]{5,16}" // PhoneNo 10-14 Digits
    case acceptAll = ""
}


extension String {
    
    func login(email : String? , password : String?) -> Bool {
        if  isValid(type: .email, info: email) && isValid(type: .password, info: password)
        {
            return true
        }
        return false
    }
    
    func isValidRegEx(_ testStr: String, _ regex: RegEx) -> Bool {
        let stringTest = NSPredicate(format:"SELF MATCHES %@", regex.rawValue)
        let result = stringTest.evaluate(with: testStr)
        return result
    }
    
    func signUp(name : String?, email : String? , password : String?) -> Bool{
        if isValid(type : .name , info : name) && isValid(type : .email , info : email) && isValid(type : .password , info : password){
            return true
        }
        return false
    }
    func addKid(name : String?) -> Bool{
        if isValid(type : .kidName , info : name){
            return true
        }
        return false
    }

    func validateChangePassword(old : String? , new : String? , confirm : String?) -> Bool{
        
        if ((old?.isEmpty) ?? true || (old?.isBlank) ?? true){
            Alerts.shared.show(alert: .error, message: AlertMessage.enterOldPassword.rawValue , type : .info)
            return false
        }   else  if ((new?.isEmpty) ?? true || (new?.isBlank) ?? true){
            Alerts.shared.show(alert: .error, message: AlertMessage.enterNewPassword.rawValue , type : .info)
            return false
        }
        else  if ((confirm?.isEmpty) ?? true || (confirm?.isBlank) ?? true){
            Alerts.shared.show(alert: .error, message: AlertMessage.enterConfirmPassword.rawValue , type : .info)
            return false
        }
        else if !isValid(type: .password, info: new){
            return false
        }else if new != confirm{
            Alerts.shared.show(alert: .error, message: AlertMessage.matchConfirmAndNew.rawValue , type : .info)
            return false
        }
        else{
            return true
        }
    }
    
  
    private func isValid(type : FieldType , info: String?) -> Bool {
        guard let validStatus = info?.handleStatus(fieldType : type) else {
            return true
        }
        let errorMessage = validStatus
       // print(errorMessage)
        Alerts.shared.show(alert: .error, message: errorMessage , type : .info)
        return false
    }
    
    func handleStatus(fieldType : FieldType) -> String? {
        
        switch fieldType {
        case  .name , .kidName:
            return  isValidName.message(type: fieldType)
        case .email   :
            return  isValidEmail.message(type: fieldType)
        case .password :
            return  isValid(password: 6, max: 15).message(type: fieldType)

        default:
            return  isValidInformation.message(type: fieldType)
        }
    }
    
    
    
    var isNumber : Bool {
        if let _ = NumberFormatter().number(from: self) {
            return true
        }
        return false
    }
    
    var hasSpecialCharcters : Bool {
        return  rangeOfCharacter(from: CharacterSet.letters.inverted) != nil
    }
    
    var isEveryCharcterZero : Bool{
        var count = 0
        self.characters.forEach {
            if $0 == "0"{
                count += 1
            }
        }
        if count == self.characters.count{
            return true
        }else{
            return false
        }
    }
    
    
    
    public func toString(format: String , date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: date)
    }
    
    public var length: Int {
        return self.characters.count
    }
    
    public var isEmail: Bool {
        let dataDetector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
        let firstMatch = dataDetector?.firstMatch(in: self, options: NSRegularExpression.MatchingOptions.reportCompletion, range: NSRange(location: 0, length: length))
        return (firstMatch?.range.location != NSNotFound && firstMatch?.url?.scheme == "mailto")
    }
    
    public var isBlank: Bool {
        get {
            let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
            return trimmed.isEmpty
        }
    }
    
    func isValid(password min: Int , max: Int) -> Status {
        if length < 0 { return .empty }
        if isBlank  { return .allSpaces }
        if characters.count >= min && characters.count <= max{
            return .valid
        }
        return .pwd
    }
    
    var isValidEmail : Status {
        if length < 0 { return .empty }
        if isBlank { return .allSpaces }
       // if isEmail { return .valid }
        if !isValidRegEx(self, RegEx.email){return .inValid}
        
        return .valid
    }
    
    var isValidInformation : Status {
        if length < 0 { return .empty }
        if isBlank { return .allSpaces }
        return .valid
    }
    
    var isValidExtension : Status {
        if hasSpecialCharcters { return .hasSpecialCharacter }
        if self.characters.count < 6  && isNumber { return .valid }
        if self.characters.count == 0 { return .valid }
        return .inValid
    }
    
    var isValidPhoneNumber : Status {
        if length <= 0 { return .empty }
        if isBlank { return .allSpaces }
        if isEveryCharcterZero { return .allZeros }
        // if !hasSpecialCharcters { return .emptyCountrCode }
        if characters.count >= 6 && self.characters.count <= 15 { return .valid
        }else{
            return .mobileNumberLength
        }
    }
    
    var isValidName : Status {
        if length < 0 { return .empty }
        if isBlank { return .allSpaces }
        //if hasSpecialCharcters { return .hasSpecialCharacter }
        //if !isValidRegEx(self, RegEx.alphabeticStringWithSpace){return .hasSpecialCharacter}
        if length < 2 || length > 40{return .nameLength}
        return .valid
    }
    
    func isValidCardNumber(length max:Int ) -> Status {
        if length < 0 { return .empty }
        if isBlank { return .allSpaces }
        if hasSpecialCharcters { return .hasSpecialCharacter }
        if isEveryCharcterZero { return .allZeros }
        if characters.count >= 16 && characters.count <= max{
            return .valid
        }
        return .inValid
    }
    
    var isValidCVV : Status {
        if hasSpecialCharcters { return .hasSpecialCharacter }
        if isEveryCharcterZero { return .allZeros }
        if isNumber{
            if self.characters.count >= 3 && self.characters.count <= 4{
                return .valid
            }else{ return .inValid }
        }else { return .notANumber }
    }
    
    var isValidZipCode : Status {
        if length < 0 { return .empty }
        if isEveryCharcterZero { return .allZeros }
        if isBlank { return .allSpaces }
        if hasSpecialCharcters {return.zip}
        if length != 6 {return .pinCode}
        // if !isNumber{ return .notANumber }
        
        return .valid
    }
    
    var isValidAmount :  Status {
        if length < 0 { return .empty }
        if isBlank { return .allSpaces }
        if !isNumber{ return .notANumber }
        return .valid
    }
    
}

