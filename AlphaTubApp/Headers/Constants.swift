//
//  Constants.swift
//  cozo
//
//  Created by Sierra 4 on 05/05/17.
//  Copyright © 2017 . All rights reserved.


import Foundation
import UIKit
import SwiftyJSON

extension String {
    
    enum FieldType : String{
        case email = "Email"
        case password = "Password"
        case name = "Full Name"
        case kidName = "Player Name"
        
        var localized: String {
            return NSLocalizedString(self.rawValue, comment: "")
        }
    }
    
    enum Status : String {
        case empty = "Please Enter "
        case allSpaces = "Enter the "
        case valid
        case inValid = " Please enter a valid "
        case allZeros = "Please enter a valid "
        case hasSpecialCharacter = " can only contain A-z, a-z characters only"
        case nameLength = " length should be in between 2 - 40 characters"
        case notANumber = " must be a number "
        case emptyCountrCode = "Enter country code "
        case mobileNumberLength = " Contact Number should be of atleast 6 - 15 number"
        case pwd = "Password length should be between 6-15 characters"
        case pinCode = "PinCode length should be 6 characters long"
        case zip = "Pincode should not contain special characters"
        
        func message(type : FieldType) -> String? {
            switch self {
            case .hasSpecialCharacter: return type.rawValue + rawValue
            case .nameLength: return type.rawValue + rawValue
            case .valid: return nil
            case .emptyCountrCode: return rawValue
            case .pwd: return rawValue
            case .mobileNumberLength : return rawValue
            case .pinCode , .zip : return rawValue
            default: return rawValue + type.rawValue
            }
        }
    }
}

enum Alert : String{
    case success = "Success"
    case oops = "Oops"
    case login = "Login Successfull"
    case ok = "Ok"
    case cancel = "Cancel"
    case error = "Alert"
    
    var localized: String {
        return NSLocalizedString(self.rawValue, comment: "")
    }
}

enum AlertMessage : String{
    case savedSuccess = "Image saved to photos Successfully"
    case validCharacter = "Please enter the correct word"
    case leaveSheet = "Are you sure you want to exit without saving your sheet?"
    case creatingSheet = "Please wait while creating Sheet"
    case chooseRelation = "Please enter a relation"
    case unableToUpload = "Unable to upload image, please retry."
    case quitMsg = "Are you sure you want to quit this game."
    case fetchingData = "Please wait while fetching images from server"
    case playerDeleted = "Player Deleted Successfully"
    case sheetDeleted = "Sheet Deleted Successfully"
    case unableToFetchSheet = "Please wait while fetching image from server"
    case enterValidDate = "Please enter valid start and end time"
    case profileUpdated = "Profile Updated Successfully"
    case addKidFirst = "Please Add Players first to play a Sheet"
    case enterAlphabet = "Please Enter Alphabet Name"
    case noInternet = "Your Internet connection appears to be offline."
    case addValidDate = "Please Enter a valid DOB."
    case enterOldPassword = "Please enter old password"
    case enterNewPassword = "Please enter new password"
    case enterConfirmPassword = "Please enter confirm password"
    case matchConfirmAndNew = "New Password and Confirm Password must be same"
    case loginSuccessfull = "Logged in Successfully"
    case logoutSuccess = "Logged out Successfully"
    case selectImage = "Please Select a profile picture"
    case sessionExpired = "Your Session has been Expired. Please login again"
    case resetLinkSend = "Password reset link sent to your mail successfully"
    case selectLanguageAndSheet = "Please select language and sheet size first"
    case enterSheetName = "Please Enter Sheet Title"
    case noTemplates = "No templates available at the moment"
    case sheetCreated = "Sheet created successfully"
    case sheetUpdated = "Sheet updated successfully"
    var localized: String {
        return NSLocalizedString(self.rawValue, comment: "")
    }
}

//var arrayRelationship = ["Kid" , "Student", "Other"]

enum TitleType : String{
    case port  = "Port"
    case noOfPlay = "No of Played time: "
    case correct = "Correct : "
    case leave = "Exit"
    case selectDuration = "Select Duration(in sec)"
    case skip = "Skip"
    case update = "Update"
    case normalUpdate = "A new update is available. Do you want to update it now."
    case forceUpdate = "Your App seems to be outdated , you need to update your App."
    case timeTaken = "Time Taken: "
    case quit = "Quit"
    case remove = "Remove"
    case avgTime = "Avg time "
    case lastTime = "Last time "
    case avgScore = "Avg score "
    case lastScore = "Last score "
    case editSheet = "Update "
    case createSheet = "Create "
    case edit = "Edit"
    case play = "Play"
    case relation = "Relationship"
    case login = "Login"
    case alert = "Alert"
    case addAnother = "Add"
    case addImage = "Add Image"
    case editKid = "Edit Player"
    case addKid = "Add Player"
    case confirm = "Confirm"
    case logout = "Sign out"
    case logoutMsg = "Are you sure you want to Sign-out?"
    case setting = "Setting"
    case ok = "Ok"
    case cancel = "Cancel"
    case camera = "Camera"
    case gallery = "Gallery"
    case addPhoto = "Add Photo"
    case allowPermission = "Allow Permission"
    case permissionMsg = "Please allow Permission from Settings"
    case permissionAllow = "Please allow Permission from Settings to Create Custom Sheet"

    case language = "Select Language"
    case sheetSize = "Select Size"
    case sheetName = "Sheet Title"
    case done = "Done"
    
    var localized: String {
        return NSLocalizedString(self.rawValue, comment: "")
    }
 }


prefix operator /
prefix func /(value : String?) -> String {
    return value.unwrap()
}

var arr = ["Dev" , "Test" , "Client"]
var arrPort = ["http://52.35.152.26:3000/api/","http://52.35.152.26:3001/api/","http://52.35.152.26:3002/api/"]

