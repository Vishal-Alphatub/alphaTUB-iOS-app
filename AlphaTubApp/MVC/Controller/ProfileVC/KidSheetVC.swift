//
//  KidSheetVC.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import Optik

class KidSheetVC: BaseVC {

    //MARK::- OUTLETS
    
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lblNoData: UILabel!
    
    //MARK::- PROPERTIES
    var hero : String?
    var kidData : KidData?
    var arrData : [ListData]?
    var collectionViewDataSource : CollectionViewDataSource?{
        didSet{
            collectionView?.dataSource = collectionViewDataSource
            collectionView?.delegate = collectionViewDataSource
        }
    }
    
    //MARK::- LIFECYLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionBack(_ sender: UIButton) {
        popVC()
    }
}

extension KidSheetVC{
    //MARK::- Functions
    func didSelectFunc(index : Int){
        guard let vc = R.storyboard.main.graphVC()else {return}
        vc.kidData = self.kidData
        vc.sheetData = self.arrData?[index]
        pushVC(vc)
    }
    func onViewDidLoad(){
        img.heroID = hero
        let nib = R.nib.sheetCollectionCell()
        collectionView.register(nib, forCellWithReuseIdentifier: CellIdentifiers.SheetCollectionCell.rawValue)
        configureCollectionView()
        lblName.text = /kidData?.name
        img.kf.setImage(with: URL(string : /kidData?.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil, completionHandler: nil)
        let tapGesture2: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(KidSheetVC.tapImage))
        img.addGestureRecognizer(tapGesture2)
        getSheets()
    }
    func tapImage(){
        let imageDownLoader = KFImageDownLoader()
        var imageURLs = [URL]()
        guard let img = URL(string : /kidData?.profilePic?.original) else {return}
        imageURLs.append(img)
        let destVC = Optik.imageViewer(withURLs: imageURLs, initialImageDisplayIndex: 0, imageDownloader: imageDownLoader, activityIndicatorColor: .white, dismissButtonImage: #imageLiteral(resourceName: "ic_cancle_circle"), dismissButtonPosition: .topTrailing)
        destVC.view.heroID = hero
        destVC.isHeroEnabled = true
        self.presentVC(destVC)
    }
}

//MARK::- CONFIGURE COLLECTIONVIEW
extension KidSheetVC {
    func configureCollectionView(){
        let width = UIScreen.main.bounds.width / 4
        collectionViewDataSource = CollectionViewDataSource(items: arrData  , collectionView: collectionView, cellIdentifier: CellIdentifiers.SheetCollectionCell.rawValue, headerIdentifier: "", cellHeight: 128, cellWidth: (width  )  , cellSpacing: 0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? SheetCollectionCell
            guard let item = item as? ListData else {return}
            cell?.configureSheetData(item: item, index: indexpath.item)

        }, aRowSelectedListener: { (indexPath) in
            self.didSelectFunc(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
        }, scrollViewListener: {(UIScrollView) in
        })
        collectionView?.reloadData()
    }
}

//MARK::- API
extension KidSheetVC{
    func getSheets(){
        APIManager.shared.request(with: HomeEndpoint.getSheets(flag:  SheetType.all.rawValue, skip: "0", limit: "0", id: self.kidData?.id), completion: { [weak self] (response) in
            switch response{
            case .success(let res):
                guard let res = res as? LanguageModel else {return}
                self?.arrData = res.data?.list ?? []
                self?.collectionViewDataSource?.items = self?.arrData
                self?.lblNoData.isHidden = !(res.data?.list?.isEmpty ?? false)
                //AnimatableReload.reload(collectionView: self?.collectionView ?? UICollectionView(), animationDirection: .left)
                self?.collectionView.reloadData()
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
                self?.lblNoData.isHidden = !(self?.arrData?.isEmpty ?? false)
            }
            }, isLoaderNeeded: true)
    }
}

