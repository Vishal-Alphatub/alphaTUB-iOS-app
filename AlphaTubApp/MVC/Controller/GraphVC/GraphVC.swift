//  GraphVC.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit

class GraphVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var lblLastTitle: UILabel!
    @IBOutlet weak var btnPlay: UIButton!
    @IBOutlet weak var lblLastVal: UILabel!
    @IBOutlet weak var lblAvgTitle: UILabel!
    @IBOutlet weak var viewGraph: LineChart!
    @IBOutlet weak var lblAvgVal: UILabel!
    @IBOutlet weak var btnTimePlay: UIButton!
    @IBOutlet weak var btnValuePlay: UIButton!
    @IBOutlet weak var btnSoundPlay: UIButton!
    @IBOutlet weak var lblSheetName: UILabel!
    @IBOutlet weak var btnStart: UIButton!
    @IBOutlet weak var btnEnd: UIButton!
    @IBOutlet weak var viewY: UIView!
    @IBOutlet weak var viewX: UIView!
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var lblDetail: UILabel!
    @IBOutlet weak var lblSingleEntry: UILabel!
    @IBOutlet weak var viewDetail: UIView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblFirst: UILabel!
    @IBOutlet weak var lblSecond: UILabel!
    @IBOutlet weak var lblAteempt: UILabel!
    
    
    //MARK::- PROPERTIES
    var selectedIndex = 0
    var isHome = false
    var yyValues: [CGFloat] = []
    var xValues: [String] = []
    var xv : [CGFloat] = [5 , 10 , 15 , 50]
    var yv = ["" , "" , "" , ""]
    var spacing = 100
    var kidData : KidData?
    var sheetData : ListData?
    var startTime : Date?
    var endTime : Date?
    var isTimePlay = 0
    var isAttempt = false
    var timePLayData : [TimePlayAnalytics]?
    var valuePlayData : [ValuePlayAnalytics]?
    var soundPlayData : [SoundPlayAnalytics]?
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        viewGraph.isHidden = true
        //btnPlay.isHidden = isHome
        onViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        viewGraph.isHidden = true
        viewDetail.isHidden = true
        lblAteempt.isHidden = true
        lblDetail.text = ""
        hitAPI()
    }
    
    //MARK::- BUTTON ACTIONS
    @IBAction func btnActionTimePlay(_ sender: UIButton) {
        isTimePlay = 0
        manageButtonPress(btn1 : btnTimePlay, btn2 :  btnValuePlay , btn3 : btnSoundPlay)
        setUpGraph()
    }
    
    @IBAction func btnActionSoundPlay(_ sender: UIButton) {
        isTimePlay = 1
        manageButtonPress(btn1 : btnSoundPlay, btn2 :  btnValuePlay , btn3 : btnTimePlay)
        setUpGraph()
    }
    
    
    @IBAction func btnActionValuePlay(_ sender: UIButton) {
        isTimePlay = 2
        manageButtonPress(btn1 : btnValuePlay, btn2 :  btnTimePlay , btn3 : btnSoundPlay)
        setUpGraph()
    }
    @IBAction func btnActionBack(_ sender: UIButton) {
        if isHome{
            gotoHome()
        }else{
            popVC()}
    }
    
    @IBAction func btnActionPlay(_ sender: UIButton) {
        guard let vc = R.storyboard.main.gameTypeVC() else {return}
        vc.sheetId = /sheetData?.id
        vc.playerId = kidData
        vc.data = sheetData
        pushVC(vc)
    }
    
    @IBAction func btnActionStart(_ sender: UIButton) {}
    @IBAction func btnActionEnd(_ sender: UIButton) {}
    @IBAction func btnActionRefresh(_ sender: UIButton) {
        guard let vc = R.storyboard.main.pickTimeVC() else {return}
        vc.delegate = self
        vc.start = startTime
        vc.end = endTime
        presentVC(vc)
    }
    
    @IBAction func btnActionHideView(_ sender: UIButton) {
        viewDetail.isHidden = true
    }
    
    //MARK::- FUNCTIONS
    func onViewDidLoad(){
        endTime = Date()
        startTime = Date()
        lblSheetName.text = /sheetData?.itemName
        isTimePlay = selectedIndex
        switch isTimePlay{
        case 0:
            manageButtonPress(btn1 : btnTimePlay, btn2 :  btnValuePlay , btn3 : btnSoundPlay)
            break
        case 1:
            manageButtonPress(btn1 : btnSoundPlay, btn2 :  btnValuePlay , btn3 : btnTimePlay)
            break
        default:
            manageButtonPress(btn1 : btnValuePlay, btn2 :  btnTimePlay , btn3 : btnSoundPlay)
        }
        viewX.isHidden = true
        viewY.isHidden = true
        plotGraph(data: [0.0], labels: [""])
    }
    
    func manageButtonPress(btn1 : UIButton , btn2 : UIButton , btn3 : UIButton){
        btn1.isSelected = true
        btn2.isSelected = false
        btn3.isSelected = false
        btn1.backgroundColor = UIColor.clear
        btn2.backgroundColor = UIColor.white
        btn3.backgroundColor = UIColor.white
        viewDetail.isHidden = true
    }
}

//MARK::- EXTENSION Graph Functions
extension GraphVC{
    func setUpGraph(){
        viewGraph.isHidden = true
        xValues = []
        yyValues = []
        lblDetail.text = ""
        if isTimePlay == 0{
            lblAvgTitle.text = TitleType.avgTime.rawValue
            lblLastTitle.text = TitleType.lastTime.rawValue
            lblLastVal.text = ((timePLayData?.last?.timeTakenInTimePlay ?? 0.0).toInt / 1000 ).description + " s"
            var avgTime = 0.0
            for (index , item) in (timePLayData?.enumerated())!{
                if item.timeTakenInTimePlay != 0{
                    xValues.append(self.isAttempt ? ("" + (index + 1).description) : /item.date)
                    avgTime = avgTime + ((item.timeTakenInTimePlay ?? 0.0) / 1000)
                    let val = CGFloat(((item.timeTakenInTimePlay ?? 0.0) / 1000).toInt)
                    yyValues.append(val)}
            }
            lblAvgVal.text = avgTime == 0.0 ? "0s" : ((avgTime.toInt / (timePLayData?.count == 0 ? 1 : (timePLayData?.count)! ) ) .description + " s")
            
        }else if isTimePlay == 2{
            
            lblAvgTitle.text = TitleType.avgScore.rawValue
            lblLastTitle.text = TitleType.lastScore.rawValue
            lblLastVal.text = (valuePlayData?.last?.rightAnswerInValuePlay ?? 0.0).toInt.description + " %"
            var avgScore = 0.0
            for (index ,item) in (valuePlayData?.enumerated())!{
                if item.noOfValuePlay != 0{
                    xValues.append(self.isAttempt ? ("" + (index + 1).description) : /item.date)
                    let val = CGFloat((item.rightAnswerInValuePlay ?? 0.0).toInt)
                    yyValues.append(val)
                    avgScore = avgScore + (item.rightAnswerInValuePlay ?? 0.0)}
            }
            lblAvgVal.text = (avgScore.toInt / (valuePlayData?.count == 0 ? 1 :  (valuePlayData?.count)!) ).description + " %"
        }else{
            
            lblAvgTitle.text = TitleType.avgScore.rawValue
            lblLastTitle.text = TitleType.lastScore.rawValue
            lblLastVal.text = (soundPlayData?.last?.rightAnswerInSoundPlay ?? 0.0).toInt.description + " %"
            var avgScore = 0.0
            for (index ,item) in (soundPlayData?.enumerated())!{
                if item.noOfSoundPlay != 0{
                    xValues.append(self.isAttempt ? ("" + (index + 1).description) : /item.date)
                    let val = CGFloat((item.rightAnswerInSoundPlay ?? 0.0).toInt)
                    yyValues.append(val)
                    avgScore = avgScore + (item.rightAnswerInSoundPlay ?? 0.0)}
            }
            lblAvgVal.text = (avgScore.toInt / (soundPlayData?.count == 0 ? 1 :  (soundPlayData?.count)!) ).description + " %"
        }
        lblNoData.isHidden = (xValues.count != 0)
        viewGraph.isHidden = (xValues.count == 0)
        lblAvgTitle.isHidden = (xValues.count == 0)
        lblLastVal.isHidden = (xValues.count == 0)
        lblAvgVal.isHidden = (xValues.count == 0)
        lblLastTitle.isHidden = (xValues.count == 0)
        
        if xValues.count != 0{
            lblSingleEntry.isHidden = xValues.count != 1      //uncomment it if need single y val
            lblSingleEntry.text = xValues.first
            lblDetail.text = isTimePlay == 0 ?  "Time Taken(in sec)" : "Correct Answer(in %)"
                lblAteempt.isHidden = !(self.isAttempt)
            plotGraph(data: yyValues, labels: xValues)
        }else{
            lblSingleEntry.isHidden = true
            lblAteempt.isHidden = true
        }
    }
}




