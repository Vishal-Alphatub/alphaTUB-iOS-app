//
//  KidsNameCell.swift
//  AlphaTubApp
//
//  Created by OSX on 06/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import IBAnimatable

protocol KidDelegate{
    func editKid(index : Int)
}

class KidsNameCell: UITableViewCell {
    
    //MARK::- OUTLETS
    @IBOutlet weak var imgProfile: AnimatableImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var btnEdit: UIButton?
    
    //MARK::- PROPERTIES
    var delegate : KidDelegate?
    
    //MARK::- CELL CYCLE
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    //MARK::- FUNCTIONS
    func configureCell(data : KidData? , index : Int){
        btnEdit?.tag = index
        lblName.text = /data?.name
        imgProfile.kf.setImage(with: URL.init(string: /data?.profilePic?.original), placeholder: #imageLiteral(resourceName: "ic_profile"), options: nil, progressBlock: nil , completionHandler  :nil)
    }
   
    //MARK::- BUTTON ACTION
    @IBAction func btnActionEdit(_ sender: UIButton) {
        delegate?.editKid(index: sender.tag)
    }
}
