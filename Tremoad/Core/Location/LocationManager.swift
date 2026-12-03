//
//  LocationManager.swift
//  Tremoad
//
//  Created by Muhammet emin Kocaman on 3.12.2026.
//

import Foundation
import CoreLocation

@Observable
class LocationManager : NSObject ,CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private(set) var userLocation : CLLocation?
    private(set) var  authorizationStatus : CLAuthorizationStatus = .notDetermined
    override init() {
        super.init()
        manager.delegate = self
    }

    func requestPermission()  {
        manager.requestWhenInUseAuthorization()
    }
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        if authorizationStatus == .authorizedWhenInUse{
            manager.startUpdatingLocation()
        }
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        userLocation = locations.last
    }

}
