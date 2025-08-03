////
////  LocationManager.swift
////  BusinessDirectory
////
////  Created by Aseem 13 on 18/01/17.
////  Copyright © 2017 Taran. All rights reserved.
////
//
//import UIKit
//import CoreLocation
//
//class LocationManager: NSObject,CLLocationManagerDelegate {
//
//    var locationManager : CLLocationManager?
//    var currentLoc : CLLocation?
//    var latitude = CLLocationDegrees()
//    var longitude = CLLocationDegrees()
//    var address : String?
//    var name : String?
//    var valBool = false
//
//    override init() {
//        super.init()
//        locationInitializer()
//        updateLocation()
//    }
//
//    static let shared = LocationManager()
//
//    func updateUserLocation(){
//        valBool = false
//        locationInitializer()
//        updateLocation()
//    }
//
//    func updateHotspotLocation(){
//        valBool = true
//        locationInitializer()
//        updateLocation()
//    }
//
//
//    func updateLocation(){
//        locationManager?.delegate = self
//        locationManager?.startUpdatingLocation()
//    }
//
//    func locationInitializer(){
//        locationManager = CLLocationManager()
//        locationManager?.delegate = self
//        locationManager?.desiredAccuracy = kCLLocationAccuracyBest
//        locationManager?.requestWhenInUseAuthorization()
//
//    }
//
//    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
//        switch status {
//        case .authorizedWhenInUse,.authorizedAlways:
//            locationManager?.startUpdatingLocation()
//        case .notDetermined:
//            locationManager?.requestWhenInUseAuthorization()
//        case .restricted,.denied:
//        }
//    }
//
//
//
//    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
//
//        currentLoc = locations.last
//        if let lat = currentLoc?.coordinate.latitude ,let lng = currentLoc?.coordinate.longitude {
//            if lat == 0.0 && lng == 0.0{
//                latitude = CLLocationDegrees(/UserSingleton.shared.lat) ?? 0.0
//                longitude = CLLocationDegrees(/UserSingleton.shared.long) ?? 0.0
//            }else{
//            latitude = lat
//            longitude = lng
//            UserSingleton.shared.lat = lat.description
//            UserSingleton.shared.long = lng.description
//            Utility.functions.calculateAddress(lat: lat, long: lng, responseBlock: { [weak self] (coordinates, address,name,_,_,_) in
//                    self?.name = name
//                    self?.address = address
//                    UserSingleton.shared.location = address
//                    if !(self?.valBool ?? false ){
//                    self?.locationManager?.stopUpdatingLocation()
//                    self?.locationManager?.delegate = nil}
//                })
//
//            }
//        }
//    }
//}

