//
//  ChooseKidCollectionCell.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import IBAnimatable

class ChooseKidCollectionCell: UICollectionViewCell {
    
    //MARK::- OUTLETS
    
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var img: AnimatableImageView!
    @IBOutlet weak var viewBackground: AnimatableView!

    
    //MARK::- FUNCTIONS
    func configureCell(data : KidData , index : Int , selectedIndex : Int){
        lblName.text = /data.name
        img.kf.setImage(with: URL(string : /data.profilePic?.original ), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil, completionHandler: nil)
        if index == selectedIndex{
            lblName.textColor = UIColor.white
            viewBackground.backgroundColor = UIColor.blue()
        }else{
            viewBackground.backgroundColor
                = UIColor.clear
            lblName.textColor = UIColor.black
        }
    }
    
    
}
