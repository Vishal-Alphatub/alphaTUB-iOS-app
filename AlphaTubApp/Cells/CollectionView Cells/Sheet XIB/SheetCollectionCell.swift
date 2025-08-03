//
//  SheetCollectionCell.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import IBAnimatable

protocol DeleteSheet{
    func cross(index : Int)
}

class SheetCollectionCell: UICollectionViewCell {
    
    //MAAK::- OUTLETS
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var heightName: NSLayoutConstraint!
    @IBOutlet weak var btnCross: UIButton!
    @IBOutlet weak var lblCount: AnimatableLabel!
    
    var delegate  : DeleteSheet?
    
    //MARK::- CELL CYCLE
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    //MARK::- FUNCTION
    func configureSheetData(item : ListData , index : Int){
        lblName.text = item.itemName
        img.kf.setImage(with: URL(string : /item.image?.thumbnail), placeholder: #imageLiteral(resourceName: "img_placeholder"), options: nil, progressBlock: nil, completionHandler: nil)
        btnCross.tag = index
        lblCount.isHidden = false
        lblCount.text = /item.playedCount?.description
        lblCount.isHidden = /item.playedCount?.description == "0"
    }
    
    func setData(item : LastPlayed?){
        img.kf.setImage(with: URL(string : /item?.itemId?.image?.thumbnail), placeholder: #imageLiteral(resourceName: "img_placeholder"), options: nil, progressBlock: nil, completionHandler: nil)
        lblName.text = /item?.itemId?.itemName
        lblCount.isHidden = true
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionCross(_ sender: UIButton) {
        delegate?.cross(index: sender.tag)
    }
}
