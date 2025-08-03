//
//  CustomGalleryCell.swift
//  AlphaTubApp
//
//  Created by OSX on 09/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import IBAnimatable
import Photos

class CustomGalleryCell: UICollectionViewCell  {
    
    //MARK::- OUTLETS
    @IBOutlet weak var img: AnimatableImageView!
    
    //MARK::- FUNCTIONS
    func configure(item : UIImage?){
        guard let item = item else {return}
        self.img.image = item
    }

}       
