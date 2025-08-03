
import UIKit
import NVActivityIndicatorView
import EZSwiftExtensions
import Photos

class Utility: NSObject, NVActivityIndicatorViewable {
    static let functions = Utility()
    let geoCoder = CLGeocoder()
    let formatter = DateFormatter()
    
    override init() {
        super.init()
    }
    
    @available(iOS 10.0, *)
    static func shared() -> AppDelegate {
        return (UIApplication.shared.delegate as! AppDelegate)
    }
    
    func loader()  {
        //ez.runThisInMainThread {
             Utility.shared().window?.rootViewController?.startAnimating(nil, message: nil, messageFont: nil, type: .orbit, color: UIColor.blue(), padding: nil, displayTimeThreshold: nil, minimumDisplayTime: nil)
        //}
        
    }
    
    func removeLoader()  {
       // ez.runThisInMainThread {
            Utility.shared().window?.rootViewController?.stopAnimating()
       // }
       
    }
    func showActionSheetWithStringButtons(  buttons : [String] , success : @escaping (String) -> ()) {
        
        let controller = UIAlertController(title: nil, message: nil, preferredStyle: UIAlertControllerStyle.actionSheet)
        for button in buttons{
            let action = UIAlertAction(title: button , style: .default, handler: { (action) -> Void in
                success(button)
            })
            controller.addAction(action)
        }
        let cancel = UIAlertAction(title: TitleType.cancel.rawValue , style: UIAlertActionStyle.cancel) { (button) -> Void in
            success("cancel")
        }
        controller.addAction(cancel)
        controller.view.tintColor = UIColor.red()
        ez.topMostVC?.present(controller, animated: true) { () -> Void in
        }
    }
    
    func isCameraPermission(actionOkButton: ((_ isOk: Bool) -> Void)? = nil){
        let cameraMediaType = AVMediaTypeVideo
        let cameraAuthorizationStatus = AVCaptureDevice.authorizationStatus(forMediaType: cameraMediaType)
        switch cameraAuthorizationStatus {
        case .authorized: actionOkButton!(true)
        case .restricted: actionOkButton!(false)
        case .denied: actionOkButton!(false)
        case .notDetermined:
            AVCaptureDevice.requestAccess(forMediaType: AVMediaTypeVideo, completionHandler: { (granted) in
                
                if granted {
                    actionOkButton!(true)
                }else {
                    actionOkButton!(false)
                }
            })
        }
    }
    
    func accessToPhotos(actionOkButton: ((_ isOk: Bool) -> Void)? = nil){
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .authorized: actionOkButton!(true)
        case .restricted: actionOkButton!(false)
        case .denied: actionOkButton!(false)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization({ (newStatus) in
                if (newStatus == PHAuthorizationStatus.authorized) {
                    
                    actionOkButton!(true)
                }else {
                    actionOkButton!(false)
                }
            })
        }
    }

    
    func dateFromMilliseconds(ms: Int64) -> String {
        let temp = Date(timeIntervalSince1970:Double(ms) / 1000.0)
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
        //dateFormatter.timeZone = TimeZone.current
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        return  dateFormatter.string(from: temp)
    }
    
    func convertArrayIntoJson(array: [String]?) -> NSString? {
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: array ?? [], options: JSONSerialization.WritingOptions.prettyPrinted)
            var string = NSString(data: jsonData, encoding: String.Encoding.utf8.rawValue) ?? ""
            print(string)
            string = string.replacingOccurrences(of: "\n", with: "") as NSString
            string = string.replacingOccurrences(of: "\\\"", with: "\"") as NSString
            string = string.replacingOccurrences(of: "\\", with: "") as NSString // removes \
            string = string.replacingOccurrences(of: "/", with: "") as NSString
            return string
        }
        catch let error as NSError{
            print(error.description)
            return ""
        }
    }
    
  
    
//    func getChatTime(timestamp : Double?) -> String{
//        let date = NSDate(timeIntervalSince1970: timestamp ?? 0.0)
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "MMM d, h:mm a"
//        let localDate = dateFormatter.string(from: date as Date)
//        return localDate
//
//    }
//
//    func getCurTime() -> String {
//        let date = Date(timeIntervalSince1970: Date.timeIntervalSinceReferenceDate)
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "MMM d, h:mm a"
//        return dateFormatter.string(from: date)
//    }
    }
    




//    public func calculateDate(time : String) -> String {
//        let dateFormatter: DateFormatter = DateFormatter()
//        dateFormatter.timeZone = TimeZone(abbreviation: "GMT")
//        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
//        guard let locationDate: Date =  dateFormatter.date(from: time) as Date? else { return "" }
//        print(locationDate)
//        dateFormatter.dateFormat = "MMM d, yyyy"
//        dateFormatter.timeZone = NSTimeZone.local
//        let timeStamp = dateFormatter.string(from: locationDate)
//        print(timeStamp)
//        return  timeStamp
//    }
//
//    public func calculateShipmentDate(time : String?) -> String {
//        let dateFormatter: DateFormatter = DateFormatter()
//        dateFormatter.timeZone = TimeZone(abbreviation: "GMT")
//        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
//        guard let tempTime = time else { return "" }
//        guard let locationDate: Date =  dateFormatter.date(from: tempTime) as Date? else { return "" }
//        print(locationDate)
//        dateFormatter.dateFormat = "MMM d,yyyy"
//        dateFormatter.timeZone = NSTimeZone.local
//        let timeStamp = dateFormatter.string(from: locationDate)
//        print(timeStamp)
//        return  timeStamp
//    }
//
//
//
//    static func getHourMinuteFromSeconds(seconds: NSNumber) -> String {
//        var str = ""
//        let hours = seconds.intValue / 3600
//        let remainder = seconds.intValue % 3600
//        let minutes = remainder / 60
//        //let seconds = remainder % 60
//
//        if hours > 0 {
//            str = "\(hours) Hr "
//        }
//        if minutes > 0 {
//            str = str + "\(minutes) Min"
//        }
//        return str
//    }
//
//   static func appendOptionalStrings(strings : [String?],separator : String) -> String{
//        return strings.flatMap{$0}.joined(separator: separator)
//    }
//
//    static func get24HrTimeFromTimestamp(timestamp: Int64) -> String {
//        let date = Date(timeIntervalSince1970: TimeInterval(timestamp))
//        print(date)
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "HH:mm"
//        var day = 0
//        var hr = 0
//        let min = 0
//        let str = dateFormatter.string(from: date)
//        let dateNew = dateFormatter.date(from: str)
//        if (dateNew?.hour)! > 23 {
//            day = hr/24
//            hr = hr - (day*24)
//        }
//
//        return "\(day)" + "-d" + "\(hr)" + "-h" + "\(min)" + "-m"
//    }
//
//    static func getDateMonthFromTimestamp(timestamp: NSNumber) -> String {
//        let date = Date(timeIntervalSince1970: timestamp.doubleValue)
//
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "dd MMM"
//
//        return dateFormatter.string(from: date)
//    }
//
//    static func get12HrTimeFromTimestamp1(timestamp: Double) -> String {
//        let date = Date(timeIntervalSince1970: timestamp)
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "hh:mm a"
//
//        return dateFormatter.string(from: date)
//    }
//
//
//
//
//
//    static func getDateTimestampInDBFormat(date:Date) -> Double {
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateStyle = .short
//        dateFormatter.dateFormat = "MM/dd/yyyy"
//
//        let dateString = dateFormatter.string(from: date)
//        let date = dateFormatter.date(from: dateString)
//        let timeInDouble = Double(date!.timeIntervalSince1970)
//        let rnd = round(timeInDouble)
//        return (round(timeInDouble))
//    }
//
//    static func getCurrentMillis()->Int64 {
//        return Int64(Date().timeIntervalSince1970 * 1000)
//    }
//

