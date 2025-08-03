


import Foundation
import UIKit

enum Colors : String {
    
    case appTheme = "0x0067BC"
    case appThemeLowAlpha = "0x79C1E2"
    case blue = "0x0085BC"
    case gray = "0xD1D1D1"
    case green = "0x6CA83B"
    case revenueGraphLineColor = "0x006FBA"
    case revenueGraphFillColor = "0x1B8CC7"
    
    
    func color() -> UIColor {
        return UIColor(hexString: self.rawValue) ?? .white
    }
    
}

enum Font : String {
    
    case avenierMedium = "AvenirNext-Medium"
    
    func font(size: CGFloat ) -> UIFont {
        
        return UIFont(name: Font.avenierMedium.rawValue, size: size) ?? .systemFont(ofSize: size)
        
    }
    
}


extension UIColor {
    
    static func overlay() -> UIColor {
        return UIColor(red: 0, green: 0, blue: 0, alpha: 0.5)
    }
    static func blue() -> UIColor{
        return UIColor.init(hexString: "#4DABF4") ?? UIColor()
    }
    static func red() -> UIColor{
        return UIColor.init(hexString: "#FF7F38") ?? UIColor()
    }
    
    
    
    
    static func yelow() -> UIColor {
        return UIColor(red: 251/255, green: 203/255, blue: 103/255, alpha: 1.0)
    }


    static func green() -> UIColor {
        return UIColor(red: 138/255, green: 198/255, blue: 78/255, alpha: 1.0)
    }
    static func orange() -> UIColor {
        return UIColor.init(hexString: "#FF7F38") ?? UIColor()
    }
    
    static func tab() -> UIColor {
        return UIColor.init(hexString: "#FF0000") ?? UIColor()
    }
    
    static func blackRang() -> UIColor{
       return UIColor.init(hexString: "#202020") ?? UIColor()

    }    

    
    static func getRandomColor() -> UIColor{
        
        let randomRed:CGFloat = CGFloat(drand48())
        
        let randomGreen:CGFloat = CGFloat(drand48())
        
        let randomBlue:CGFloat = CGFloat(drand48())
        
        return UIColor(red: randomRed, green: randomGreen, blue: randomBlue, alpha: 1.0)
        
    }
}

