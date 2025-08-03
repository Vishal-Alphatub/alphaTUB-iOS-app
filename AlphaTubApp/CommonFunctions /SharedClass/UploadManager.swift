//
// import AWSS3
// import Foundation
// import AVKit
// import AVFoundation
//
//
//
// var imgAddress : URL? = nil
// var l = arc4random()
// var simg : Data?
//
// func getKey (path : String?) -> String {
//
//    let today = Int(Date().timeIntervalSince1970)
//    let url = "\(today)" + ".jpeg"
//
//    return url
// }
//
//
// class S3 {
//
//    static func upload(image : UIImage?,contentType : String = ".jpeg" , success : @escaping (String) -> () , failure : @escaping (String?) -> ())  {
//        Utility.functions.loader()
//        let imag = image?.resize(with: 1200)
//        l=l+1
//        let documentsDirectoryURL = try! FileManager().url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
//        let fileURL = documentsDirectoryURL.appendingPathComponent("Image"+"\(l)"+contentType)
//        imgAddress = fileURL
//        if !FileManager.default.fileExists(atPath: fileURL.path){
//            do {
//                try UIImageJPEGRepresentation(imag!, 0.5)?.write(to: URL(fileURLWithPath: fileURL.path), options: .atomic)
//                let uploadRequest: AWSS3TransferManagerUploadRequest = AWSS3TransferManagerUploadRequest()
//                uploadRequest.bucket = "alphatubnew"
//                uploadRequest.key = getKey(path: fileURL.path)
//                uploadRequest.body = imgAddress!
//                uploadRequest.contentType = contentType
//                let transferManager = AWSS3TransferManager.default()
//                transferManager.upload(uploadRequest).continueWith(executor: AWSExecutor.default(), block: { (task) -> Any? in
//                    if task.error != nil {
//                        Utility.functions.removeLoader()
//                        if task.isCompleted {
//                            failure(task.error?.localizedDescription )
//                            _ =  transferManager.cancelAll()
//                        }
//                    } else {
//                        Utility.functions.removeLoader()
//                        let str =  "https://s3-us-west-2.amazonaws.com/alphatubnew/" +  uploadRequest.key!
//                        success(uploadRequest.key!)
//                    }
//                    return nil
//                })
//            }
//            catch {
//                print(error)
//            }
//        }
//    }
// }
//

