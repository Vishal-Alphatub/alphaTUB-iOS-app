
import Foundation




public func dateConvert(time : Date) -> String{
    let dateFormatter : DateFormatter = DateFormatter()
    dateFormatter.dateFormat = "h:mm a"
    let date = dateFormatter.string(from: time)
    return date
}
public func dateConvertFull(time : String) -> String{
    let dateFormatter : DateFormatter = DateFormatter()
    let dateFormatter1 : DateFormatter = DateFormatter()
    
    dateFormatter.dateFormat = "h:mm a"
    let date = dateFormatter.date(from: time)
    dateFormatter1.dateFormat = "HH:mm"
    let dateNew = dateFormatter1.string(from: date ?? Date())
    return dateNew
}

public func calculateDate(time : String) -> String {
    let dateFormatter: DateFormatter = DateFormatter()
    dateFormatter.timeZone = TimeZone(abbreviation: "GMT")
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
    guard let locationDate: Date =  dateFormatter.date(from: time) as Date? else { return "" }
  //  print(locationDate)
    dateFormatter.dateFormat = "EEE, MMM d, yyyy - h:mm a"
    dateFormatter.timeZone = NSTimeZone.local
    let timeStamp = dateFormatter.string(from: locationDate)
  //  print(timeStamp)
    return  timeStamp
}


