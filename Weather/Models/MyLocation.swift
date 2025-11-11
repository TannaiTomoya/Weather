//
//  MyLocation.swift
//  Weather
//
//  Created by 丹内智弥 on 2025/11/11.
//

import CoreLocation

struct MyLocation: Identifiable {
    let id: UUID = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
}
