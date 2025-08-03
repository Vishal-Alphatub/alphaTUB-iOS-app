//Apple AcountApple
//alphatub@gmail.com    

//GMAIL
//alphatub@gmail.com

//FACEBOOK
//developer.codebrew@gmail.com


import Foundation

enum DeviceConstants : String{
    case deviceType = "2"
    case deviceToken = "token"
}
enum LoginBy : String{
    case email = "email"
    case social = "social"
}

enum GameType : String{
    case timePlay = "1"
    case valuePlay = "2"
    case soundPlay = "3"
}

enum SheetType : String{
    case all = "0"
    case custom = "3"
    case original = "1"
    case downloadable = "2"
}

enum Role : String{
    case roleParent = "0"
    case roleDesigner = "1"
}
enum RegisteredBy : String{
    case email = "1"
    case social = "2"
}
enum FlagType : String{
    case player = "1"
    case sheet = "2"
}

enum ParameterType : String{
    case language = "2"
    case size = "5"
    case template = "6"
}

enum PurchaseType : String{
    case notPurchase = "0"
    case digitalPurchase = "1"
    case physicalPurchase = "2"
}

enum PlayType  : String{
    case both = "0"
    case time = "1"
    case value = "2"
}

enum APIConstants : String {

    case appImageUrl = "https://s3-us-west-2.amazonaws.com/alphatubnew/"  //s3 bucket link
    
    //case basePath =  "http://52.35.152.26:3000/api/"   //Developer
    //case basePath =  "http://52.35.152.26:3001/api/"   //Test
    case basePath =  "https://app.alphatub.com/api/"   //Live
    case storeLink = "http://54.68.70.61/alphatub_web/#/mobile/mobileStore?token=" //client
    //case storeLink = "http://54.68.70.61/alphatub_web_test/#/mobile/mobileStore?token=" //test
    //case storeLink = "http://54.68.70.61/alphatub_web_dev/#/mobile/mobileStore?token="//dev

    case version = "https://itunes.apple.com/us/app/alphatub/id1356533153?ls=1&mt=8"
    
    
    case statusCode = "statusCode"
    case message = "message"
    case login = "user/login"
    case signup = "user/register"
    case logout = "user/logout"
    case accessTokenLogin = "user/accessTokenLogin"
    case addEditPlayer = "user/parent/addEditPlayers"
    case getProfile = "user/getProfile"
    case changePassword = "user/changePassword"
    case editProfile = "user/editProfile"
    case forgetPassword = "user/forgotPassword"
    case getData = "user/getData"
    case addEditSheets = "user/addEditSheets"
    case uploadImage = "others/uploadImageOnServer"
    case getSheets = "user/parent/getSheets"
    case deleteData = "user/parent/deleteData"
    case storeGameAnalytics = "user/parent/storeGameAnalytics"
    case getAnalytics = "user/parent/getAnalytics"
    case versioning = "user/checkAppVersion"
    case getSheetsDetails = "user/getSheetDetails"
}

enum Keys : String
{
    case imageThumb = "imageThumb"
    case id = "_id"
    case role = "role"
    case loginBy = "loginBy"
    case emailId = "emailId"
    case password = "password"
    case socialId = "socialId"
    case deviceType = "deviceType"
    case deviceToken = "deviceToken"
    case appVersion = "appVersion"
    case socialImageUrl = "socialImageURL"
    case registerBy = "registeredBy"
    case name = "name"
    case email = "email"
    case skip = "skip"
    case limit = "limit"
    case relation = "relation"
    case dob = "dob"
    case old = "oldPassword"
    case new = "newPassword"
    case playerId = "playerId"
    case userBio = "userBio"
    case flag = "flag"
    case size = "size"
    case language = "language"
    
    //createsheet
    case sheetId = "sheetId"
    case purchaseType = "purchaseType"
    case itemName = "itemName"
    case price = "price"
    case desc = "desc"
    case image = "image"
    case data = "data"
    case imageOf = "imageOf"
    
    //PLay
    case timeOffset = "timeOffset"
    case playType = "playType"
    case startDateTime = "startDateTime"
    case endDateTime = "endDateTime"
    case totalPlayTime = "totalPlayTime"
    case playedData = "playedData"
    case totalRight = "totalRight"
    case totalWrong = "totalWrong"
    case totalCharacters = "totalCharacters"
    case totalNotAnswered = "totalNotAnswered"
    
    case itemId = "itemId"
    
    
}

enum Validate : String {
    case none
    case success = "200"
    case successVerification = "201"
    case failure = "Failure"
    case invalidAccessToken = "401"
    case fbError = "405"
    
    func map(response message : String?) -> String? {
        switch self {
        case .success:
            return message
        case .failure :
            return message
        case .invalidAccessToken :
            return message
        case .fbError :
            return message
        default:
            return nil
        }
    }
}

enum Response {
    case success(AnyObject?)
    case failure(String? )
}

typealias OptionalDictionary = [String : Any]?


struct Parameters {
    
    static let login : [Keys] = [.role , .loginBy , .emailId ,.password , .socialId , .deviceType , .deviceToken , .appVersion]
    static let signup : [Keys] = [.role , .name , .email , .password , .socialId , .registerBy , .deviceToken , .appVersion , .socialImageUrl , .deviceType]
    static let logout : [Keys] = []
    static let accessTokenLogin : [Keys] = [.role ,.deviceType , .deviceToken , .appVersion , .skip , .limit]
    static let addEditPlayer : [Keys] = [.relation , .name , .dob , .playerId]
    static let getProfile : [Keys] = [.role]
    static let changePassword : [Keys] = [.old , .new]
    static let editProfile : [Keys] = [.role ,.name , .email , .userBio]
    static let forgetPassword : [Keys] = [.email]
    static let getData : [Keys] = [.flag , .skip , .limit , .size , .language]
    static let addEditSheets : [Keys] = [.sheetId , .language  , .size , .purchaseType , .itemName , .desc , .price , .image , .data , .imageThumb]
    static let uploadImage : [Keys] = [.imageOf]
    static let getSheets : [Keys] = [.flag , .skip , .limit  , .playerId]
    static let deleteData : [Keys] = [.flag , .id]
    static let storeGameAnalytics : [Keys] = [.playerId  , .sheetId , .timeOffset , .playType , .startDateTime , .endDateTime ,  .totalPlayTime ,  .totalCharacters  , .totalWrong , .totalRight  , .totalNotAnswered ]
    static let getAnalytics : [Keys] = [.playerId , .sheetId , .startDateTime , .endDateTime ,  .timeOffset , .playType]
    static let versioning : [Keys] = [.deviceType]
    static let getSheetDetails : [Keys] = [.itemId]
}


