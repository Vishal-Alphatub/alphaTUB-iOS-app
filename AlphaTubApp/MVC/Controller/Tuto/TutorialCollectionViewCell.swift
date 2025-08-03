//
//  TutorialCollectionViewCell.swift
//  WhrzAtApp
//
//  Created by Sierra 4 on 18/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

class TutorialCollectionViewCell: UICollectionViewCell {
    
    //MARK::- PROPERTIES
  
    var arrData = ["Create your own Sheets","Select Sheet to Play","Select Player and Game Type" , "Play and Learn" , "View Game Analytics"]
    var arrImg = [#imageLiteral(resourceName: "3")  , #imageLiteral(resourceName: "5") , #imageLiteral(resourceName: "1") , #imageLiteral(resourceName: "2") , #imageLiteral(resourceName: "4")]
    
    //MARK::- OUTLETS
    @IBOutlet weak var img: UIImageView?
    @IBOutlet weak var heading: UILabel?
    
    //MARK::- FUNCTIONS
    func configureCell(index : Int){
        img?.image = self.arrImg[index]
        heading?.text = self.arrData[index]
    }
    
}
