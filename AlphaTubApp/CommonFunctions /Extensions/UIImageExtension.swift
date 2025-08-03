//
//  UIImageExtension.swift
//  AplhaTub
//
//  Created by Sierra 4 on 04/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import UIKit
import Kingfisher
import EZSwiftExtensions

//MARK::- UIIMAGE EXTENSION
extension UIImage {
    func resize(with width: CGFloat) -> UIImage? {
        var imageView : UIImageView?
        imageView = UIImageView(frame: CGRect(origin: .zero, size: CGSize(width: width, height: CGFloat(ceil(width/self.size.width * self.size.height)))))
        imageView?.contentMode = .scaleAspectFit
        imageView?.image = self
        UIGraphicsBeginImageContextWithOptions(imageView?.bounds.size ?? CGSize.init(width: 0, height: 0), false, scale)
        guard let context = UIGraphicsGetCurrentContext() else { return nil }
        imageView?.layer.render(in: context)
        guard let result = UIGraphicsGetImageFromCurrentImageContext() else { return nil }
        UIGraphicsEndImageContext()
        return result
    }
    
}

//MARK::- UIIMAGEPICKERCONTROLLER
extension UIImagePickerController
{
    override open var shouldAutorotate: Bool {
        return false
    }
    
    override open var supportedInterfaceOrientations : UIInterfaceOrientationMask {
        return .landscapeRight
    }
}


