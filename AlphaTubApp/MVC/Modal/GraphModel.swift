//
//  GraphModel.swift
//  AlphaTubApp
//
//  Created by OSX on 29/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import Foundation
import ObjectMapper

class GraphModel: Mappable{
    var message: String?
    var data: GraphData?
    var statusCode: Int?
    
    required init?(map: Map){
    }
    func mapping(map: Map){
        message <- map["message"]
        data <- map["data"]
        statusCode <- map["statusCode"]
    }
}

class GraphData : Mappable{
    var unitOfDisplay : String?
    var timePlayAnalytics : [TimePlayAnalytics]?
    var valuePlayAnalytics :  [ValuePlayAnalytics]?
    var soundPlayAnalytics :  [SoundPlayAnalytics]?

    required init?(map : Map) {
    }
    func mapping(map :Map){
        unitOfDisplay <- map["unitOfDisplay"]
        timePlayAnalytics <- map["timePlayAnalytics"]
        valuePlayAnalytics <- map["valuePlayAnalytics"]
        soundPlayAnalytics <- map["soundPlayAnalytics"]

    }
}

class TimePlayAnalytics : Mappable{
    var date : String?
    var noOfTimePlay : Int?
    var timeTakenInTimePlay : Double?
    required init?(map : Map) {
    }
    func mapping(map  :Map){
        date <- map["date"]
        noOfTimePlay <- map["noOfTimePlay"]
        timeTakenInTimePlay <- map["timeTakenInTimePlay"]
    }
}

class ValuePlayAnalytics : Mappable{
    var date : String?
    var noOfValuePlay : Int?
    var rightAnswerInValuePlay : Double?
    var wrongAnswerInValuePlay : Double?
    var notAnswerInValuePlay  :Double?
    required init?(map : Map) {
    }
    func mapping(map  :Map){
        date <- map["date"]
        noOfValuePlay <- map["noOfValuePlay"]
        rightAnswerInValuePlay <- map["rightAnswerInValuePlay"]
        wrongAnswerInValuePlay <- map["wrongAnswerInValuePlay"]
        notAnswerInValuePlay <- map["notAnswerInValuePlay"]
    }
}

class SoundPlayAnalytics : Mappable{
    var date : String?
    var noOfSoundPlay : Int?
    var rightAnswerInSoundPlay : Double?
    var wrongAnswerInSoundPlay : Double?
    var notAnswerInSoundPlay  :Double?
    required init?(map : Map) {
    }
    func mapping(map  :Map){
        date <- map["date"]
        noOfSoundPlay <- map["noOfSoundPlay"]
        rightAnswerInSoundPlay <- map["rightAnswerInSoundPlay"]
        wrongAnswerInSoundPlay <- map["wrongAnswerInSoundPlay"]
        notAnswerInSoundPlay <- map["notAnswerInSoundPlay"]
    }
}


