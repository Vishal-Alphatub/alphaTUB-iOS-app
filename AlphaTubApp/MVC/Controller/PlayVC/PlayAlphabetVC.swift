//
//  PlayAlphabetVC.swift
//  AlphaTubApp
//
//  Created by OSX on 08/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import AVFoundation
import EZSwiftExtensions
import MZTimerLabel
import SRCountdownTimer

protocol PickAnswerDelegate{
    func answerVal(isTrue : Bool , index : Int)
}

class PlayAlphabetVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var imgAlphabet: UIImageView!
    @IBOutlet weak var lblTime: MZTimerLabel!
    @IBOutlet weak var btnSideMenu: UIButton!
    @IBOutlet weak var countDown: SRCountdownTimer!
    
    let synt = AVSpeechSynthesizer()
    
    
    //MARK::- POPERTIES
    var arrAlphabets = [ #imageLiteral(resourceName: "peg_a") , #imageLiteral(resourceName: "peg_b") , #imageLiteral(resourceName: "peg_c") , #imageLiteral(resourceName: "peg_d") , #imageLiteral(resourceName: "peg_e") , #imageLiteral(resourceName: "peg_f") , #imageLiteral(resourceName: "peg_g") , #imageLiteral(resourceName: "peg_h") , #imageLiteral(resourceName: "peg_i") , #imageLiteral(resourceName: "peg_j") , #imageLiteral(resourceName: "peg_k") , #imageLiteral(resourceName: "peg_l") , #imageLiteral(resourceName: "peg_m") , #imageLiteral(resourceName: "peg_n") , #imageLiteral(resourceName: "peg_o") , #imageLiteral(resourceName: "peg_p") , #imageLiteral(resourceName: "peg_q") , #imageLiteral(resourceName: "peg_r") , #imageLiteral(resourceName: "peg_s")  ,#imageLiteral(resourceName: "peg_t") , #imageLiteral(resourceName: "peg_u") , #imageLiteral(resourceName: "peg_v") , #imageLiteral(resourceName: "peg_w") , #imageLiteral(resourceName: "peg_x") , #imageLiteral(resourceName: "peg_y") , #imageLiteral(resourceName: "peg_z")]
    var timerVal = 0
    var alphabetData : TemplateData?
    var delegate : PickAnswerDelegate?
    var tag : Int?
    var image : UIImage?
    var timer : Timer?
    var isSoundPlay = false
    var player : KidData?
    var data : ListData?
    var lang : String = "en-US"
    var start : String?
    var end : String?
    var arrAnswers = [String]()
    var arrData : [TemplateData]?
    var index = 0
    
    //MARK::- LIFE CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionMenu(_ sender: UIButton) {
        if isSoundPlay{
            countDown.pause()
        }
        guard let vc = R.storyboard.main.resumeRestartVC() else {return}
        vc.delegate = self
        lblTime.pause()
        presentVC(vc)
    }
    @IBAction func btnActionListen(_ sender: UIButton) {
        if isSoundPlay{
            listenVoice()
            return
        }
        let myUtterance = AVSpeechUtterance(string: /alphabetData?.word)
        //myUtterance.rate = 1.0
        myUtterance.voice = AVSpeechSynthesisVoice(language : self.lang)
        synt.stopSpeaking(at: .immediate)
        synt.speak(myUtterance)
        
    }
    @IBAction func btnActionOk(_ sender: UIButton) {
        if isSoundPlay{
            showNextImage(val: "1")
            return
        }
        delegate?.answerVal(isTrue: true , index : tag ?? 0)
        self.dismiss(animated: false, completion: nil)
    }
    @IBAction func btnActionCancel(_ sender: UIButton) {
        if isSoundPlay{
            showNextImage(val: "-1")
            return
        }
        delegate?.answerVal(isTrue: false ,index : tag ?? 0)
        self.dismiss(animated: false, completion: nil)
    }
}

//MARK::- EXTENSION FUNCTIONS
extension PlayAlphabetVC{
    func onViewDidLoad(){
        do {try AVAudioSession.sharedInstance().setCategory(AVAudioSessionCategoryPlayback)}
        catch let error as NSError {print("Error: Could not set audio category: \(error), \(error.userInfo)")}
        countDown.delegate = self
        countDown.lineColor = UIColor.blue()
        lblTime.isHidden = !isSoundPlay
        btnSideMenu.isHidden = !isSoundPlay
        countDown.isHidden = !isSoundPlay
        if isSoundPlay{
            arrData = data?.data ?? []
            restart()
            return
        }
        imgAlphabet.kf.indicatorType = .activity
        imgAlphabet.kf.setImage(with: URL(string : /alphabetData?.image), placeholder: image ?? UIImage(), options: nil, progressBlock: nil) { (img, _, _, _) in
        }
    }
    
    func listenVoice(){
        let myUtterance = AVSpeechUtterance(string: /arrData?[index].word)
       // myUtterance.rate = 1.0
        myUtterance.voice = AVSpeechSynthesisVoice(language : self.lang)
        synt.stopSpeaking(at: AVSpeechBoundary.immediate)
        synt.speak(myUtterance)
    }
    
    func annimate(){
        UIView.transition(with: self.imgAlphabet,duration: 0.5,options: .transitionFlipFromLeft,animations: {
        },
                          completion: nil)
    }
    
    func gotoHome(){
        guard let initialNavVC = R.storyboard.login.instantiateInitialViewController() else{return}
        guard let VC = R.storyboard.main.homeScreenVC() else {return}
        initialNavVC.viewControllers = [VC]
        UIView.transition(with: UIApplication.shared.keyWindow!, duration: 0.5, options: .transitionFlipFromLeft , animations: { () -> Void in
            UIApplication.shared.keyWindow?.rootViewController = initialNavVC
        }) { (completed) -> Void in
        }
    }
    
    func setImage(){
        imgAlphabet.kf.indicatorType = .activity
        imgAlphabet.kf.setImage(with: URL(string : /arrData?[index].image), placeholder:arrData?[index].img, options: nil, progressBlock: nil, completionHandler: nil)
    }
    
    func showNextImage(val : String){
        if index == arrData?.count ?? 0{return}
        countDown.start(beginingValue: timerVal)
        arrAnswers[index] = val
        index = index + 1
        print("Tapped time")
        print(index)
        
        if index == arrData?.count ?? 0{
            quit()
            return}
        annimate()
        setImage()
        listenVoice()
    }
    
    func updateAlphabet(){
        if (ez.topMostVC is PlayAlphabetVC) && (isSoundPlay == true){
            if arrAnswers == [] {return}
            showNextImage(val: "0")
            
        }
    }
}

//MARK::- API
extension PlayAlphabetVC{
    func quitGame(){
        hitAPI()
    }
    func hitAPI(){
        var totalRight = 0
        var totalWrong = 0
        var totalNotAnswered = 0
        self.arrAnswers.forEachEnumerated({ (index, item) in
            switch item{
            case "0":
                totalNotAnswered = totalNotAnswered + 1
                break
            case "-1":
                totalWrong = totalWrong + 1
                break
            default :
                totalRight = totalRight + 1
                break
            }
        })
        let timeoffset = ((NSTimeZone.local as NSTimeZone).secondsFromGMT / 60).description
        APIManager.shared.request(with: HomeEndpoint.play(playerId: player?.id, sheetId: /data?.id, timeOffset: timeoffset, playType: GameType.soundPlay.rawValue, startDateTime: self.start, endDateTime: self.end, totalPlayTime: /(lblTime.getTimeCounted().toInt * 1000).description,totalCharacter: arrData?.count.description ?? "0" , totalWrong:
            totalWrong.description , totalRight: totalRight.description , totalNotAnswered: totalNotAnswered.description), completion: { [weak self] (response) in
                switch response{
                case .success(_):
                    guard let vc = R.storyboard.main.resultVC() else {return}
                    vc.isTimeGame = false
                    vc.correct = totalRight.description
                    vc.total = totalNotAnswered.description
                    vc.wrong = totalWrong.description
                    vc.kidData = self?.player
                    vc.sheetData = self?.data
                    vc.selectedIndex = 1
                    self?.pushVC(vc)
                    
                case .failure(let msg):
                    Alerts.shared.show(alert: .error, message: msg, type: .info)
                }
            }, isLoaderNeeded: true)
    }
}

//MARK::- DELEGATE PLAY PAUSE
extension PlayAlphabetVC : GameFunction{
    func restart(){
        index = 0
        countDown.start(beginingValue: timerVal)
        arrAnswers = []
        self.arrData?.forEachEnumerated({ (index, item) in
            self.arrAnswers.append("0")
            if index < self.arrAlphabets.count{
                item.img = self.arrAlphabets[index]}
        })
        arrData = arrData?.shuffled()
        lblTime.reset()
        lblTime.start()
        start = (Date().description)
        listenVoice()
        //imgAlphabet.setImageWithURL(/arrData?[index].image)
        setImage()
        
    }
    func quit(){
        countDown.pause()
        lblTime.pause()
        end = (Date().description)
        quitGame()
    }
    func resume(){
        countDown.resume()
        lblTime.start()
    }
}

//MARK::-  TIMER DELEGATE

extension PlayAlphabetVC : SRCountdownTimerDelegate{
    func timerDidEnd() {
        self.updateAlphabet()
    }
}



