//
//  MyLocationView.swift
//  Weather
//
//  Created by 丹内智弥 on 2025/11/11.
//

import SwiftUI
import MapKit

struct MyLocationView: View {
    //マップの表示の位置→ユーザーの初期表示に設定
    @State private var position:MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var tappedPoint:CLLocationCoordinate2D = CLLocationCoordinate2D()
    @State var myLocations:[MyLocation] = []
    
    var body: some View {
        Text("coordinate: \(tappedPoint.latitude), \(tappedPoint.longitude)")
        MapReader{ maxProxy in
            Map(position: $position){
                UserAnnotation()
            }
            .mapStyle(.standard)
            .mapControls{
                MapUserLocationButton()//ユーザー位置に戻るボタン
                MapCompass()//コンパス
                MapScaleView()//縮尺表示
                
                //地図が表示された時の処理、locationは画面常に表示された点の座標
                    onTapGesture {location in
                //タップされた画面上の点の座標を地図上に変換できた時の処理
                        if let coordinate = maxProxy.convert(location, from: .local) {tappedPoint = coordinate
                            
                        }
                }
            }
        }
        }
    }
#Preview {
    MyLocationView()
}
