//  CreateSheetExtension.swift
//  AlphaTubApp
//
//  Created by OSX on 20/12/17.
//  Copyright © 2017 OSX. All rights reserved.

import Photos
import Kingfisher
import EZSwiftExtensions

//MARK::- COLLECTIONVIEWCONFIGURE
extension CreateSheetVC{
    func configureCollectionViewGallery(){
        let width = UIScreen.main.bounds.width / 6
        collectionViewdataSourceGallery = CollectionViewDataSource(items: arrImages , collectionView: collectionViewGallery, cellIdentifier: CellIdentifiers.CustomGalleryCell.rawValue, headerIdentifier: "", cellHeight: width, cellWidth: width  , cellSpacing: 0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? CustomGalleryCell
            guard let item = item as? UIImage else{return}
            cell?.configure(item: item)
            //cell?.img.isHidden = indexpath.item == 0
        }, aRowSelectedListener: { (indexPath) in
            self.isChangeLabel = false
            self.didSelectFuncGallery(index : indexPath.item)
        }, willDisplayCell: { (indexPath) in
        }, scrollViewListener: {(UIScrollView) in
        })
        collectionViewGallery?.reloadData()
    }
    func configureCollectionView(){
        let width = UIScreen.main.bounds.width / 3
        let height = collectionView.frame.size.height - 20
        collectionViewdataSource = CollectionViewDataSource(items: arrData  , collectionView: collectionView, cellIdentifier: CellIdentifiers.CreateSheetCollectionCell.rawValue, headerIdentifier: "", cellHeight: height, cellWidth: width  , cellSpacing: 0, configureCellBlock: { (cell, item, indexpath) in
            let cell = cell as? CreateSheetCollectionCell
            guard let item = item as? TemplateData else {return}
            cell?.delegate = self
            cell?.configureCell(item : item , index : indexpath.item)
        }, aRowSelectedListener: { (indexPath) in
            
        }, willDisplayCell: { (indexPath) in
        }, scrollViewListener: {(UIScrollView) in
            //self.managePageControl()
        })
        collectionView?.reloadData()
        collectionView?.contentInset.left = UIScreen.main.bounds.width / 1.5
        collectionView?.contentInset.right = UIScreen.main.bounds.width / 1.5
    }
}

//MARK::- EXTENSION FETCHING IMAGES
extension CreateSheetVC{
    func fetchImagesFomGallery(){
        PHPhotoLibrary.requestAuthorization { (status) in
            switch status {
            case .authorized:
                let fetchOptions = PHFetchOptions()
                let sortOrder = [NSSortDescriptor(key: "creationDate", ascending: false)]
                fetchOptions.sortDescriptors = sortOrder
                let allPhotos = PHAsset.fetchAssets(with: .image, options: fetchOptions)
                self.composeArray(allPhotos)
            case .denied, .restricted:
                self.showAlert(title: TitleType.allowPermission.rawValue, desc: TitleType.permissionAllow.rawValue, btn: TitleType.setting.rawValue, isCancel: false, success: {
                    self.openSetting()
                })
            case .notDetermined:
                print("Not determined yet")
            }
        }
    }
    
    func composeArray(_ assets: PHFetchResult<PHAsset>) {
        Utility.functions.loader()
        let manager = PHImageManager.default()
        let options = PHImageRequestOptions()
        options.deliveryMode = .fastFormat
        options.isSynchronous = true
        arrImages = []
        ez.runThisInMainThread {
            assets.enumerateObjects({ (asset, index, _) in
                if index < 300{
                    let imageSize = CGSize(width: 160, height: 160)
                    manager.requestImage(for: asset, targetSize: imageSize, contentMode: .aspectFill, options: options) { (image, error) in
                        guard  let img = image else {return}
                        self.arrImages.append(img)
                    }
                }
            })
            self.collectionViewdataSourceGallery?.items = self.arrImages
            self.collectionViewGallery.reloadData()
            Utility.functions.removeLoader()
        }
    }
}

//MARK::- DELEGATE
extension CreateSheetVC : AlphabetName{
    func tappedName(index: Int) {
        managePageControl()
        isChangeLabel = true
        if currentAlphabetIndex == -1 {return}
        if currentAlphabetIndex != index{return}
        swipeDown()
        editAlphabetName(isShow : true)
    }
    
    func editAlphabetName(isShow : Bool ){
        collectionView?.isScrollEnabled = !isShow
        viewAlphabetName.isHidden = !isShow
        txtAlphabetName.text = self.arrData?[currentAlphabetIndex].word
        btnSaveSheet.isHidden = isShow
        btnCancelSheet.isHidden = isShow
        if isShow{
            viewAlphabetName.springAnnimateView()
        }
    }
}

//MARK::- API GET TEMPLATE
extension CreateSheetVC{
    func getEditTemplates(){
        length = data?.sizeId?.length ?? 0
        breadth = data?.sizeId?.breadth ?? 0
        arrData = data?.data ?? []
        collectionViewdataSource?.items = arrData ?? []
        tittle = data?.itemName
        sheetId = data?.id
        lblNoData.isHidden = (arrData?.count ?? 0) > 0
        size = /data?.sizeId?.id
        language = /data?.language?.id
        for item in self.arrData ?? []{
            ez.requestImage(/item.image, success: { (img) in
                item.img = img
            })
        }
        collectionView.reloadData()
    }
    
    func getTemplates(){
        APIManager.shared.request(with: HomeEndpoint.getData(flag: ParameterType.template.rawValue, skip: "0", limit: "0", size: self.size , language: self.language), completion: { [weak self] (res) in
            switch res{
            case .success(let res):
                guard let res = res as? LanguageModel else {return}
                self?.length = res.data?.lists?.first?.sizeId?.length ?? 0
                self?.breadth = res.data?.lists?.first?.sizeId?.breadth ?? 0
                self?.arrData = res.data?.lists?.first?.templateData ?? []
                self?.collectionViewdataSource?.items = self?.arrData ?? []
                self?.lblNoData.isHidden = (self?.arrData?.count ?? 0) > 0
                for item in self?.arrData ?? []{
                    ez.requestImage(/item.image, success: { (img) in
                        item.img = img
                    })
                }
                self?.collectionView.reloadData()
                
            case .failure(let msg):
                Alerts.shared.show(alert: .error, message: msg, type: .info)
                self?.lblNoData.isHidden = (self?.arrData?.count ?? 0) > 0
            }
            }, isLoaderNeeded: true)
    }
}

//MARK::- TEXTFIELD DELEGATE
extension CreateSheetVC : UITextFieldDelegate{
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool{
        return true
        return string != " "
    }
}

extension CreateSheetVC {
    func didSelectFuncGallery(index : Int){
        managePageControl()
        if currentAlphabetIndex == -1 {return}
        swipeDown()
        editAlphabetName(isShow : true)
        let img = arrImages[index]
        guard let cell = collectionView.cellForItem(at: IndexPath.init(row: currentAlphabetIndex, section: 0)) as? CreateSheetCollectionCell else {return}
        if cell.imgCropper.image == nil {
            Alerts.shared.show(alert: .error, message: AlertMessage.fetchingData.rawValue, type: .info)
            return}
        cell.imageView.image = img
        cell.imgCropper.isHidden  = false
        cell.imgCropper.contentMode = .scaleToFill
        cell.scrollView.isHidden = false
        cell.nameAlphabet.isUserInteractionEnabled = false
        cell.scrollView.showsVerticalScrollIndicator = false
        cell.scrollView.showsHorizontalScrollIndicator = false
    }
    
    func editNameOnly(){
        guard let cell = collectionView.cellForItem(at: IndexPath.init(row: currentAlphabetIndex, section: 0)) as? CreateSheetCollectionCell else{return}
        cell.nameAlphabet.text = self.txtAlphabetName.text
        cell.nameAlphabet.isUserInteractionEnabled = true
        let img = cell.viewSS.captureScreenshot()
        self.arrData?[self.currentAlphabetIndex ].word = self.txtAlphabetName.text
        self.arrData?[self.currentAlphabetIndex ].isEdit = true
        self.arrData?[(self.currentAlphabetIndex)].img = img
        self.collectionViewdataSource?.items = self.arrData
        self.editAlphabetName(isShow : false)
        self.view.endEditing(true)
    }
    
    func swipeUp(){
        swipe(val : 0)
        btnUp.setImage( #imageLiteral(resourceName: "ic_down"), for: .normal)
        isSwipeUp = true
        collectionView.isHidden = true
    }
    func swipeDown(){
        let val = UIScreen.main.bounds.height - 152 //144 // 132
        swipe(val : val)
        btnUp.setImage( #imageLiteral(resourceName: "ic_arrow_up"), for: .normal)
        isSwipeUp = false
        collectionView.isHidden = false
    }
    func swipe(val : CGFloat){
        UIView.animate(withDuration: 0.5, animations: {
            self.bottomConstraint?.constant = val
            self.view.layoutIfNeeded()
        })
    }
    
    func managePageControl(){
        guard let origin = self.collectionView?.contentOffset else{return}
        guard let size = self.collectionView?.bounds.size else{return}
        let visibleRect = CGRect(origin: origin, size: size )
        let visiblePoint = CGPoint(x: visibleRect.midX, y: visibleRect.midY)
        guard let indexPath = self.collectionView?.indexPathForItem(at: visiblePoint) else {return}
        currentAlphabetIndex = indexPath.item
    }
    
    func applicationDidBecomeActive(){
        if ez.topMostVC is CreateSheetVC{
            if !(arrImages.count > 0){
                fetchImagesFomGallery()}
        }
    }
    
    func prepareDict(item : TemplateData) -> [String : String]{
        var dict = [String : String]()
        dict["alphabetWord"] = /item.word
        dict["alphabetName"] = /item.alphabet
        dict["alphabetImage"] = /item.image
        if isEditSheet{
            dict["alphabetId"] = /item.id}
        dict["xCoordinate"] = /item.xCoordinate?.description
        dict["yCoordinate"] = /item.yCoordinate?.description
        dict["height"] = item.height?.description ?? "0"
        dict["width"] = item.width?.description ?? "0"
        dict["stencilImage"] = /item.stencilImage
        return dict
    }
    
    func composeArrayDict() -> String{
        var arrDict = Array<[String : String]>()
        if isEditSheet{
            for item in self.arrData ?? []{
                if item.isEdit ?? false{
                    arrDict.append(prepareDict(item: item))
                }
            }
        }else{
            for item in self.arrData ?? []{
                arrDict.append(prepareDict(item: item))
            }
        }
        return  ArrayOfDictToString.toJson(arrDict)
    }
}

