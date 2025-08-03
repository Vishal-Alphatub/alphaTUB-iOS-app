//
//  SheetBoardVC.swift
//  AlphaTubApp
//
//  Created by OSX on 08/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import UIKit
import IBAnimatable
import MZTimerLabel

class SheetBoardVC: BaseVC {
    
    //MARK::- OUTLETS
    @IBOutlet weak var lblSheetName: UILabel!
    @IBOutlet weak var lblKidname: UILabel!
    @IBOutlet weak var btnKidPic: AnimatableButton!
    @IBOutlet weak var imgKidProfile: AnimatableImageView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lblTime: MZTimerLabel!
    @IBOutlet weak var lblTimerTimePlay: MZTimerLabel!
    @IBOutlet weak var viewTimer: UIView!
    
    //MARK::- PROPERTIES
    var gameType : String?
    var arrData : [TemplateData]?
    var player : KidData?
    var start = "0"
    var end = "0"
    var arrAnswers = [String]()
    var sheetId : String?
    var data : ListData?
    var arrAlphabets = [ UIImage(),#imageLiteral(resourceName: "peg_a") , #imageLiteral(resourceName: "peg_b") , #imageLiteral(resourceName: "peg_c") , #imageLiteral(resourceName: "peg_d") , #imageLiteral(resourceName: "peg_e") , #imageLiteral(resourceName: "peg_f") , #imageLiteral(resourceName: "peg_g") , #imageLiteral(resourceName: "peg_h") , #imageLiteral(resourceName: "peg_i") , #imageLiteral(resourceName: "peg_j") , #imageLiteral(resourceName: "peg_k") , #imageLiteral(resourceName: "peg_l") , #imageLiteral(resourceName: "peg_m") , #imageLiteral(resourceName: "peg_n") , #imageLiteral(resourceName: "peg_o") , #imageLiteral(resourceName: "peg_p") , #imageLiteral(resourceName: "peg_q") , #imageLiteral(resourceName: "peg_r") , #imageLiteral(resourceName: "peg_s")  ,#imageLiteral(resourceName: "peg_t") , #imageLiteral(resourceName: "peg_u") , #imageLiteral(resourceName: "peg_v") , #imageLiteral(resourceName: "peg_w") , #imageLiteral(resourceName: "peg_x") , #imageLiteral(resourceName: "peg_y") , #imageLiteral(resourceName: "peg_z")]
    var collectionViewDataSource : CollectionViewDataSource?{
        didSet{
            collectionView?.dataSource = collectionViewDataSource
            collectionView?.delegate = collectionViewDataSource
        }
    }
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
        
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionSideMenu(_ sender: Any) {
        guard let vc = R.storyboard.main.resumeRestartVC() else {return}
        vc.delegate = self
        pause()
        presentVC(vc)
    }
    
    @IBAction func btnActionKidImage(_ sender: Any) {
    }
}

//MARK::- FUNCTIONS / DELEGATE
extension SheetBoardVC : GameFunction , PickAnswerDelegate{
    func onViewDidLoad(){
        lblTime.reset()
        lblTime.start()
        lblTimerTimePlay.reset()
        lblTimerTimePlay.start()
        start = Date().description
        self.arrData = data?.data ?? []
        self.arrData?.insertFirst(TemplateData.init()!)
        lblSheetName.text = data?.itemName
        lblKidname.text = /player?.name
        imgKidProfile.kf.setImage(with: URL(string : /player?.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil, completionHandler: nil)
        self.arrAnswers = []
        print(self.arrData?.count)
        self.arrData?.forEachEnumerated({ (index, item) in
            self.arrAnswers.append("0")
        })
        configureCollectionView()
        lblTimerTimePlay.isHidden = gameType == GameType.valuePlay.rawValue
        //lblTime.isHidden = gameType != GameType.valuePlay.rawValue
        viewTimer.isHidden = gameType == GameType.valuePlay.rawValue
        
    }
    
    func quit(){
        lblTime.pause()
        lblTimerTimePlay.pause()
        end = (Date().description)
        makeAnswerDict()
    }
    func restart(){
        lblTime.reset()
        lblTime.start()
        lblTimerTimePlay.reset()
        lblTimerTimePlay.start()
        start = (Date().description)
        arrAnswers = []
        self.arrData?.forEachEnumerated({ (index, item) in
            self.arrAnswers.append("0")
        })
        
        collectionView.reloadData()
    }
    func pause(){
        lblTime.pause()
        lblTimerTimePlay.pause()
    }
    func resume(){
        lblTime.start()
        lblTimerTimePlay.start()
    }
    func answerVal(isTrue : Bool , index : Int){
        arrAnswers[index] = isTrue ? "1" : "-1"
        collectionView.reloadData()
        var temp = false
        for (index,item) in self.arrAnswers.enumerated(){
            if index != 0{
    
            if item == "0"{
                temp = true
                break
            }
        }
        }
        if !temp{
            quit()
        }
    }
    
    func makeAnswerDict(){
        hitAPI()
    }
}

//MARK::- COLLECTIONVIEW CONFIGURE
extension SheetBoardVC{
    func configureCollectionView(){
        let height = (UIScreen.main.bounds.height ) / 4
        let width = (UIScreen.main.bounds.width - 40) / 7
        
        collectionViewDataSource = CollectionViewDataSource(items: arrData  , collectionView: collectionView, cellIdentifier: CellIdentifiers.sheetBoardCell.rawValue, headerIdentifier: "", cellHeight: height, cellWidth: width   , cellSpacing: 0.0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? SheetBoardCollectionCell
            guard let item = item as? TemplateData else {return}
            //cell?.imgAlphabet.kf.setImage(with: URL(string : /item.image)) //dynamic
            if indexpath.item < self.arrAlphabets.count{                     //static
                cell?.imgAlphabet.image = self.arrAlphabets[indexpath.item]
            }
            cell?.imgTick.isHidden  = self.arrAnswers[indexpath.item] == "0"
            cell?.imgTick.image = (self.arrAnswers[indexpath.item] == "1") ? #imageLiteral(resourceName: "ic_r") :  #imageLiteral(resourceName: "ic_w")
            cell?.isUserInteractionEnabled = self.arrAnswers[indexpath.item] == "0"
            
        }, aRowSelectedListener: { [weak self] (indexPath) in
            if  indexPath.item == 0{return}
            guard let vc = R.storyboard.main.playAlphabetVC() else {return}
            vc.alphabetData = self?.arrData?[indexPath.item]
            print(self?.data)
            if indexPath.item < self?.arrAlphabets.count ?? 0{
                vc.image = self?.arrAlphabets[indexPath.item]}
            vc.tag = indexPath.item
            vc.delegate = self
            vc.lang = self?.data?.language?.langCode ?? "en-US"
            self?.presentVC(vc)
            }, willDisplayCell: { (indexPath) in
                
        }, scrollViewListener: {(UIScrollView) in
            
        })
        collectionView?.reloadData()
    }
}

//MARK::- API

extension SheetBoardVC{
    func hitAPI(){
        var totalRight = 0
        var totalWrong = 0
        var totalNotAnswered = 0
        if gameType == GameType.valuePlay.rawValue{
            self.arrAnswers.forEachEnumerated({ (index, item) in
                if index == 0 {return}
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
        }
        
        let timeoffset = ((NSTimeZone.local as NSTimeZone).secondsFromGMT / 60).description
        APIManager.shared.request(with: HomeEndpoint.play(playerId: player?.id, sheetId: sheetId, timeOffset: timeoffset, playType: gameType, startDateTime: self.start, endDateTime: self.end, totalPlayTime: /(lblTime.getTimeCounted().toInt * 1000).description,totalCharacter: arrData?.count.description ?? "0" , totalWrong:
            totalWrong.description , totalRight: totalRight.description , totalNotAnswered: totalNotAnswered.description), completion: { [weak self] (response) in
                switch response{
                case .success(_):
                    guard let vc = R.storyboard.main.resultVC() else {return}
                    vc.isTimeGame = (self?.gameType == GameType.timePlay.rawValue)
                    vc.selectedIndex = (self?.gameType == GameType.timePlay.rawValue) ? 0 : 2
                    if (self?.gameType == GameType.timePlay.rawValue){
                        vc.time = /self?.lblTime.getTimeCounted().toInt.description + "s"
                    }else{
                        vc.correct = totalRight.description
                        vc.total = totalNotAnswered.description
                        vc.wrong = totalWrong.description
                    }
                    vc.kidData = self?.player
                    vc.sheetData = self?.data
                    self?.pushVC(vc)
                    
                    break
                case .failure(let msg):
                    Alerts.shared.show(alert: .error, message: msg, type: .info)
                }
            }, isLoaderNeeded: true)
    }
}

