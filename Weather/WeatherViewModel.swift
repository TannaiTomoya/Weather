//
//  WeatherViewModel.swift
//  Weather
//
//  Created by 丹内智弥 on 2025/11/09.
//

import Alamofire
import Combine
import Foundation

//APIからのレスポンスを保持するクラス
class WeatherViewModel: ObservableObject {
    //リクエスト用URLの共通部分とAPIキー
    let baseurl = APIProperties().baseUrl
    let apiKey = APIProperties().myAPIKey

    //レスポンスを保持する変数
    @Published var forecast: Forecast?
    @Published var location: UserLocation?

    //3日間予報リクエスト、引数はlatが緯度、lonが経度
    func request3DaysForecast(lat: Double, lon: Double) {

        //リクエストするためのURLをつくる
        let url = URL(string: baseurl + "/forecast.json")!

        //リクエストに含めるパラメータを募集
        let parameters: Parameters = [
            "key": apiKey,  //APIキー
            "q": "\(lat),\(lon)",  //緯度経度
            "days": "3",  //予報を取得する日数、3日分
            "lang": "ja",  //天気の概況を日本語で
        ]

        AF.request(url, method: .get, parameters: parameters)
            .responseDecodable(of: WeatherInfo.self) { response in
                switch response.result {
                case .success(let data):
                    //通信成功時の処理
                    self.forecast = data.forecast
                    self.location = data.location
                    print("LOCATION:", data.location.name)

                case .failure(let err):
                    //通信失敗時の処理
                    print("FAILED", err)
                }
            }
    }
}
