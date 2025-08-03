//
//  ChooseSheetCollectionCell.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit

class ChooseSheetCollectionCell: UICollectionViewCell {
    
    //MARK::- OUTLETS
    
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    
    //MARK::- PROPERTIES
    
    //MARK::- CELL CYCLE
    
    //MARK::- FUNCTIONS
    func configureSheetData(item : ListData , index : Int){
        lblName.text = item.itemName
        img.kf.setImage(with: URL(string : /item.image?.original), placeholder: #imageLiteral(resourceName: "img_placeholder"), options: nil, progressBlock: nil, completionHandler: nil)
    }
    
    
}
