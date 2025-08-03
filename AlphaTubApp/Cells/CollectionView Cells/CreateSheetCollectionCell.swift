//
//  CreateSheetCollectionCell.swift
//  AlphaTubApp
//
//  Created by OSX on 13/12/17.
//  Copyright © 2017 OSX. All rights reserved.
//

import UIKit
import Kingfisher
import EZSwiftExtensions

protocol AlphabetName{
    func tappedName(index : Int)
}

class CreateSheetCollectionCell: UICollectionViewCell , UIScrollViewDelegate , UIGestureRecognizerDelegate {
    
    //MARK::- OUTLETS
    @IBOutlet weak var nameAlphabet: UILabel!
    @IBOutlet weak var imgCropper: UIImageView!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var viewSS: UIView!
    @IBOutlet weak var cropperWidth: NSLayoutConstraint! // 120
    @IBOutlet weak var imgSnapShot: UIImageView!
    
    ///MARK::- PROPERTIES
    var delegate : AlphabetName?
    var item:TemplateData?
    let minimumZoomScale: CGFloat = 1.0
    let maxZoomScale: CGFloat = 2.0
    var tap  : UITapGestureRecognizer?
    
    //MARK::- CELL CYCLE
    override func awakeFromNib() {
    nameAlphabet?.isUserInteractionEnabled = true
    nameAlphabet?.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(CreateSheetCollectionCell.tapAlphabetName)))
        scrollView?.minimumZoomScale = minimumZoomScale
        scrollView?.maximumZoomScale = maxZoomScale
        scrollView?.delegate = self;
        scrollView?.setZoomScale(1.0, animated: false)
        scrollView?.isUserInteractionEnabled = true
        imageView?.isUserInteractionEnabled = true
        tap = UITapGestureRecognizer(target: self, action: #selector(CreateSheetCollectionCell.handleTap(_:)))
        tap?.delegate = self
        tap?.numberOfTapsRequired = 2
        imageView?.addGestureRecognizer(tap!)
    }
    
    //MARK::- ACTION
    func tapAlphabetName(){
        delegate?.tappedName(index: nameAlphabet.tag)
    }
    
    func configureCell(item : TemplateData? , index : Int){
        self.item = item
        nameAlphabet.tag = index
        nameAlphabet.textColor = UIColor.black
        nameAlphabet.text = /item?.word
        imgCropper.kf.setImage(with: URL(string : /item?.stencilImage))
        imgCropper.isHidden = true
        scrollView.isHidden = true
       // imgCropper.isHidden = (item?.isEdit ?? false)
        if item?.isEdit ?? false{
            imgSnapShot.image = item?.img
        }else{
            imgSnapShot.kf.indicatorType = .activity
            imgSnapShot.kf.setImage(with: URL(string : /item?.image))
        }
        self.setWidth()
    }
    
    func setWidth() {
        guard let item = self.item else { return }
        DispatchQueue.main.async {
            self.cropperWidth.constant = CGFloat((CGFloat(item.width ?? 1) / CGFloat(item.height ?? 1) ) * self.imgCropper.frame.size.height)
        }
    }
    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return imageView
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer) {
        
        let point:CGPoint = sender.location(in: self.scrollView)
        
        var zoomRect:CGRect = .zero
        
        if (scrollView?.zoomScale ?? .leastNonzeroMagnitude) == minimumZoomScale {
            zoomRect = zoomRectForScrollView(scale: maxZoomScale, centre: point)
        } else {
            zoomRect = zoomRectForScrollView(scale: minimumZoomScale, centre: point)
        }
        
        scrollView?.zoom(to: zoomRect, animated: true)
    }
    
    func zoomRectForScrollView(scale: CGFloat, centre: CGPoint) -> CGRect {
        
        var zoomRect:CGRect = .zero
        
        zoomRect.size.height = (scrollView?.frame.size.height ?? .leastNonzeroMagnitude)/scale
        zoomRect.size.width = (scrollView?.frame.size.width ?? .leastNonzeroMagnitude)/scale
        
        zoomRect.origin.x = centre.x - (zoomRect.size.width/2)
        zoomRect.origin.y = centre.y - (zoomRect.size.height/2)
        
        return zoomRect
    }
    

}
