//
//  GraphVCExtension.swift
//  AlphaTubApp
//
//  Created by OSX on 18/01/18.
//  Copyright © 2018 OSX. All rights reserved.
//

import Foundation

//MARK::- API
extension GraphVC{
    func hitAPI(){
        guard let startDate = startTime else {return}
        guard let endDate = endTime else {return}
//        if startDate > endDate{
//            Alerts.shared.show(alert: .error, message: AlertMessage.enterValidDate.rawValue, type: .info)
//            return}
        let timeoffset = ((NSTimeZone.local as NSTimeZone).secondsFromGMT / 60).description
        APIManager.shared.request(with: HomeEndpoint.getAnalytics(playerId: /kidData?.id, sheetId: sheetData?.id, startDateTime: startDate.description, endDateTime: endDate.description, timeOffset: timeoffset, playType: PlayType.both.rawValue), completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? GraphModel else {return}
                self?.timePLayData = []
                self?.valuePlayData = []
                self?.soundPlayData = []
                self?.isAttempt = /res.data?.unitOfDisplay == "DAY"
                for item in res.data?.timePlayAnalytics ?? []{
                    if item.noOfTimePlay != 0{
                        self?.timePLayData?.append(item)
                    }
                }
                for item in res.data?.valuePlayAnalytics ?? []{
                    if item.noOfValuePlay != 0{
                        self?.valuePlayData?.append(item)
                    }
                }
                
                for item in res.data?.soundPlayAnalytics ?? []{
                    if item.noOfSoundPlay != 0{
                        self?.soundPlayData?.append(item)
                    }
                }
                self?.setUpGraph()
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }
}

//MARK::- DELEGATE
extension GraphVC : TimePick {
    func pickedTime(startDate : Date , endDate : Date){
        self.startTime = startDate
        self.endTime = endDate
    }
}

//MARK::- GRAPH
extension GraphVC : LineChartDelegate {
    func graphInit(){
        viewGraph.clear()
        viewGraph.animation.enabled = true
        viewGraph.animation.duration = 1
        viewGraph.yc.axis.color = UIColor.gray
        viewGraph.xc.axis.color = UIColor.gray
        viewGraph.area = true
        viewGraph.xc.axis.inset = 30
        viewGraph.yc.axis.inset = 30
        viewGraph.xc.labels.visible = true
        viewGraph.xc.grid.count = 5
        viewGraph.yc.grid.count = 5
        viewGraph.yc.labels.visible = false
        viewGraph.yc.grid.visible = false
        viewGraph.xc.grid.visible = false
        viewGraph.delegate = self
    }
    
    func plotGraph(data : [CGFloat] , labels : [String]){
        graphInit()
        viewGraph.xc.labels.values = labels
        viewGraph.addLine(data)
    }
    
    func didSelectDataPoint(_ x: CGFloat, yValues: Array<CGFloat>) {
        let index = Int(x)
        if viewDetail.isHidden == true{
            viewDetail.isHidden = false
            viewDetail.springAnnimateView()
        }
        if index >= xValues.count{return}
        switch isTimePlay.description{
        case "0":
            lblDate.text = isAttempt ? ("Attempt " + xValues[index]) : xValues[index]
            lblFirst.text = TitleType.timeTaken.rawValue + self.yyValues[index].description + " sec"
            lblSecond.text = TitleType.noOfPlay.rawValue + /timePLayData?[index].noOfTimePlay?.description
            break
        case "1":
            lblDate.text = isAttempt ? ("Attempt " + xValues[index]) : xValues[index]
            lblFirst.text = TitleType.correct.rawValue + self.yyValues[index].description + "%"
            lblSecond.text = TitleType.noOfPlay.rawValue + /soundPlayData?[index].noOfSoundPlay?.description
            break
        default:
            lblDate.text = isAttempt ? ("Attempt " + xValues[index]) : xValues[index]
            lblFirst.text = TitleType.correct.rawValue + self.yyValues[index].description + "%"
            lblSecond.text = TitleType.noOfPlay.rawValue + /valuePlayData?[index].noOfValuePlay?.description
            break
        }
    }
}

extension GraphVC{
    func gotoHome(){
        guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
        guard let VC = R.storyboard.main.homeScreenVC() else {return}
        initialNavVC.viewControllers = [VC]
        UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromLeft , animations: { () -> Void in
            UIApplication.shared.keyWindow?.rootViewController = initialNavVC
        }) { (completed) -> Void in
        }
    }
}
