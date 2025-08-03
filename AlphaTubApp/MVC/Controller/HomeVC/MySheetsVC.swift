//
//  MySheetsVC.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit

class MySheetsVC: BaseVC {
    
    //MARK::-OUTLETS
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var btnAllSheet: UIButton!
    @IBOutlet weak var btnCustomSheet: UIButton!
    @IBOutlet weak var widthCreateNewButton: NSLayoutConstraint!
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var segment: UISegmentedControl!  
    
    //MARK::- PROPRTIES
    
    var collectionViewDataSource : CollectionViewDataSource?{
        didSet{
            collectionView?.dataSource = collectionViewDataSource
            collectionView?.delegate = collectionViewDataSource
        }
    }
    var arrDataAll = [ListData]()
    var arrDataCustom = [ListData]()
    var arrDataOriginal = [ListData]()
    var arrDataDownload = [ListData]()
    
    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        segment.selectedSegmentIndex = 0
        onViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        getSheets(isCustom: true)
    }
    
    //MARK::- BUTTON ACTION
    
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
    @IBAction func btnActionAllSheet(_ sender: UIButton) {
    }
    @IBAction func btnActionCustomSheet(_ sender: UIButton) {
    }
    @IBAction func btnActionCreateNewSheet(_ sender: UIButton) {
        guard let vc = R.storyboard.main.chooseSizeAndLanguageVC() else {return}
        self.pushVC(vc)
    }
}

extension MySheetsVC {
    //MARK::- Functions
    
    func onViewDidLoad(){
        let nib = R.nib.sheetCollectionCell()
        collectionView.register(nib, forCellWithReuseIdentifier: CellIdentifiers.SheetCollectionCell.rawValue)
        configureCollectionView()
    }
}

extension MySheetsVC : DeleteSheet{
    //MARK::- CONFIGURE COLLECTIONVIEW
    
    func configureCollectionView(){
        let width = UIScreen.main.bounds.width / 4
        let height = collectionView.frame.size.height
        
        collectionViewDataSource = CollectionViewDataSource(items: arrDataAll  , collectionView: collectionView, cellIdentifier: CellIdentifiers.SheetCollectionCell.rawValue, headerIdentifier: "", cellHeight: height, cellWidth: (width  )  , cellSpacing: 0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? SheetCollectionCell
            guard let item = item as? ListData else {return}
            cell?.configureSheetData(item : item , index : indexpath.item)
            cell?.img.heroID = indexpath.item.description
            cell?.delegate = self
            
        }, aRowSelectedListener: { (indexPath) in
            self.didSelectFuncKid(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
            
        }, scrollViewListener: {  (UIScrollView) in
            
        })
        collectionView?.reloadData()
    }
    
    func didSelectFuncKid(index : Int){
        guard let vc = R.storyboard.main.sheetPreviewVC() else {return}
        switch segment.selectedSegmentIndex{
        case 0:
            vc.data = self.arrDataAll[index]
            vc.sheetId = arrDataAll[index].id
            vc.isEditable = arrDataAll[index].purchasetype == 0
            break
        case 1:
            vc.data = self.arrDataOriginal[index]
            vc.sheetId = arrDataOriginal[index].id
            vc.isEditable = arrDataOriginal[index].purchasetype == 0
            break
        case 2:
            vc.data = self.arrDataDownload[index]
            vc.sheetId = arrDataDownload[index].id
            vc.isEditable = arrDataDownload[index].purchasetype == 0
            break
        default:
            vc.data = self.arrDataCustom[index]
            vc.sheetId = arrDataCustom[index].id
            vc.isEditable = true
            break
        }
        vc.hero = index.description
        pushVC(vc)
    }
    
    func cross(index : Int) {
    }
}

//MARK::- API
extension MySheetsVC{
    func getSheets(isCustom : Bool){
        let index = segment.selectedSegmentIndex
        APIManager.shared.request(with: HomeEndpoint.getSheets(flag: index.description, skip: "0", limit: "0", id: nil), completion: { [weak self] (response) in
            switch response{
            case .success(let res):
                guard let res = res as? LanguageModel else {return}
                switch index{
                case 0 :
                    self?.arrDataAll = (res.data?.list) ?? []
                    self?.collectionViewDataSource?.items = self?.arrDataAll
                    break
                case 1:
                    self?.arrDataOriginal = (res.data?.list) ?? []
                    self?.collectionViewDataSource?.items = self?.arrDataOriginal
                    break
                case 2:
                    self?.arrDataDownload = (res.data?.list) ?? []
                    self?.collectionViewDataSource?.items = self?.arrDataDownload
                    break
                default:
                    self?.arrDataCustom = (res.data?.list) ?? []
                    self?.collectionViewDataSource?.items = self?.arrDataCustom
                    break
                }
                self?.lblNoData.isHidden = !(res.data?.list?.isEmpty ?? false)
                self?.collectionView.reloadData()
                
            case .failure(let msg):
                self?.collectionViewDataSource?.items = []
                self?.collectionView.reloadData()
                self?.lblNoData.isHidden = false

                Alerts.shared.show(alert: .error, message: msg, type: .info)
            }
            }, isLoaderNeeded: true)
    }
}

//MARK::- DELEGATE SEGMENT CONTROL
extension MySheetsVC{
    @IBAction func segmentChange(_ sender: UISegmentedControl) {
        UIView.animate(withDuration: 0.2, animations: {
            self.widthCreateNewButton.constant = self.segment.selectedSegmentIndex == 3 ? 152 : 0
            self.view.layoutIfNeeded()
        })
        getSheets(isCustom: true)
    }
}
