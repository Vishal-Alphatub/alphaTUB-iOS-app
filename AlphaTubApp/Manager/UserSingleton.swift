
import UIKit
import SwiftyJSON
import ObjectMapper

class UserSingleton: NSObject {
    
    class var shared: UserSingleton {
        
        struct Static {
            static let instance: UserSingleton = UserSingleton()
        }
        return Static.instance
    }
    
    override init(){
        super.init()
    }
    
    deinit {
    }
    
    enum UDKeys: String{
        
        case AlphaTubUser = "AlphaTubUser"
        case AlphaTubToken  = "AlphaTubToken"
        case basePath = "AlphaTubBasepath"
        
        func save(_ value: Any) {
            
            switch self{
                
            default:
                UserDefaults.standard.set(value, forKey: self.rawValue)
                UserDefaults.standard.synchronize()
            }
        }
        
        func fetch() -> Any? {
            
            switch self{
                default:
                guard let value = UserDefaults.standard.value(forKey: self.rawValue) else { return nil}
                return value
            }
        }
        
        func remove() {
            UserDefaults.standard.removeObject(forKey: self.rawValue)
        }
        
    }
    
    var loggedInUser : RegisterUser? {
        get{
            guard let data = UDKeys.AlphaTubUser.fetch() else {
                return nil
            }
            let mappedModel = Mapper<RegisterUser>().map(JSON: data as! [String : Any])
            return mappedModel
        }
        set{
            if let value = newValue {
                UDKeys.AlphaTubUser.save(value.toJSON())
            }else{
                UDKeys.AlphaTubUser.remove()
                
            }
        }
    }
    
   
    var token : String?{
        get{
            guard let token = UDKeys.AlphaTubToken.fetch() else{return ""}
            return token as? String ?? ""
        }
        set{
            if let value = newValue{
                UDKeys.AlphaTubToken.save(value)
            }else{
                UDKeys.AlphaTubToken.remove()
            }
        }
    }
    var basePath : String?{
        get{
            guard let token = UDKeys.basePath.fetch() else{return ""}
            return token as? String ?? ""
        }
        set{
            if let value = newValue{
                UDKeys.basePath.save(value)
            }else{
                UDKeys.basePath.remove()
            }
        }
    }

    
}

