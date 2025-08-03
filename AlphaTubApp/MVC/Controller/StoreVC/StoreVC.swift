//
//  StoreVC.swift
//  AlphaTubApp
//
//  Created by OSX on 02/01/18.
//  Copyright © 2018 OSX. All rights reserved.
//

import UIKit

class StoreVC: BaseVC {

    //MARK::- OUTLETS
    @IBOutlet weak var webView: UIWebView!
    
    //MARK::- PROPERTIES
    var url : String = APIConstants.storeLink.rawValue

    //MARK::- LIFECYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        onViewDidLoad()
    }
    
    //MARK::- BUTTON ACTION
    @IBAction func btnActionBack(_ sender: Any) {
        popVC()
    }

}

//MARK::- FUNCTIONS
extension StoreVC{
    func onViewDidLoad(){
        webView?.delegate = self
        guard let user = UserSingleton.shared.loggedInUser else{return}
        if let url = URL(string: /url + /user.userDetails?.accessToken) {
            let request = URLRequest(url: url)
            webView?.loadRequest(request)
        }
    }
}

//MARK::- EXTENSION WEB VIEW DELEGATES

extension StoreVC : UIWebViewDelegate{
    
    func webViewDidStartLoad(_ webView: UIWebView) {
        Utility.functions.loader()
    }
    func webViewDidFinishLoad(_ webView: UIWebView) {
        Utility.functions.removeLoader()
    }
}
