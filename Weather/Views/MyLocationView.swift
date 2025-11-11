//
//  MyLocationView.swift
//  Weather
//
//  Created by 丹内智弥 on 2025/11/11.
//

import SwiftUI
import MapKit
import CoreLocation

struct MyLocationView: View {
    @ObservedObject var locationManager:LocationManager
    //マップの表示の位置→ユーザーの初期表示に設定
    @State private var position:MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var tappedPoint:CLLocationCoordinate2D = CLLocationCoordinate2D()
    @State private var MyLocations:[MyLocation] = []
    @State private var isPresented = false

    
    var body: some View {
        MapReader{ maxProxy in
            Map(position: $position){
                UserAnnotation()
                ForEach(MyLocations){loc in
                    Annotation(loc.name, coordinate:loc.coordinate){
                        Image(systemName:"cloud.sun.circle")
                            .resizable()
                            .foregroundStyle(.orange)
                            .frame(width: 50, height: 50)
                            .background(.white)
                            .clipShape(.circle)
                        // マーカーがタップされたときの処理
                            .onTapGesture {
                                isPresented = true
                            }
                    }
                }
            }
            .mapStyle(.standard)
            .mapControls{
                MapUserLocationButton()//ユーザー位置に戻るボタン
                MapCompass()//コンパス
                MapScaleView ()//縮尺表示
                    }

            //地図が表示された時の処理、locationは画面常に表示された点の座標
            .onTapGesture {location in
                //タップされた画面上の点の座標を地図上に変換できた時の処理
                if let coordinate = maxProxy.convert(location, from: .local) {tappedPoint = coordinate
                    generateNewLocation(coordinate: coordinate)
                }
            }
                    // マーカーの位置の天気予報を画面の下から出てくるシートとして表示
                        .sheet(isPresented: $isPresented) {
                            // マーカー(MyLocationオブジェクト)があるとき
                            if let myLocation = MyLocations.last {
                                // PointWeatherViewをシートに表示
                                PointWeatherView(locationManager: locationManager, myLocation: myLocation)
                                    .presentationDetents([.medium]) // シートの高さを画面の半分ほどに設定
                            }
                        }
                }
            }
        }
        //MyLocationオブジェクトを作って配列に追加する関数
private func generateNewLocation(coordinate:CLLocationCoordinate2D){
    let location = CLLocation(latitude: coordinate.latitude,longitude: coordinate.longitude)
    let geocoder = CLGeocoder()
    geocoder.reverseGeocodeLocation(location) { places, error in
                                                 if let error {print(error);return}
        
        if let place = places?.last{
            let address = [
                //place.name
                //place.counry
                //place.postalCode
                place.administrativeArea,
                place.locality,
                place.subLocality/*,*/
            ].compactMap{$0}.joined(separator: "")
            //地名と座標からMyLocation(name:address,coordinate:coordinate)
            let newLocation = MyLocation(name: address, coordinate: coordinate)
            DispatchQueue.main.async{
            }
        }
    }
}
#Preview {
    @Previewable @StateObject var locationManager = LocationManager()
    MyLocationView(locationManager:locationManager)
}
