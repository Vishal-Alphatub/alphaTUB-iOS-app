//
//  KidsCollectionCell.swift
//  AlphaTubApp
//
//  Created by OSX on 07/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit

class KidsCollectionCell: UICollectionViewCell {
    
    //MARK::- OUTLETS
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    
    
    //MARK::- FUNCTIONS
    func configureCell(data : Any?){
        guard let data = data as? KidData else {return}
        img.kf.setImage(with: URL(string : /data.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil, completionHandler: nil)
        lblName.text = /data.name
    }
    
    func configureAddKid(){
        img.image = #imageLiteral(resourceName: "btn_add")
        lblName.text = TitleType.addAnother.rawValue
        
    }
}
