//
//  DailyWeatherView.swift
//  Weather
//
//  Created by 丹内智弥 on 2025/11/09.
//

import SwiftUI

struct DailyWeatherView: View {
    @ObservedObject var weatherVM: WeatherViewModel
    
    var body: some View {
        ScrollView(.horizontal){
            //レスポンスに天気予報の情報があった時
            if let forecastsDay = weatherVM.forecast?.forecastsDay{
                
                
                HStack{
                    ForEach (forecastsDay, id:\.date) {forecastDay in
                        //1日分の天気予報のUI
                        VStack(spacing:5){//各部品の間隔を５に指定
                            //日付(年月日)
                            Text(forecastDay.displayDate)
                                .font(.callout)
                            //天気アイコン画像
                           AsyncImageView(urlStr: "https:\(forecastDay.day.condition.icon)")
                                .padding()
                                .scaledToFit()
                            //天気の説明(晴れ、曇り等)
                            Text(forecastDay.day.condition.text)
                                .font(.headline)
                            //最高気温℃/最低気温℃
                            HStack(spacing:0){
                                Text(forecastDay.day.maxTemp,format:.number)//
                                    .foregroundStyle(.red)
                                Text("℃/")
                                    .foregroundStyle(.secondary)
                                
                                Text(forecastDay.day.minTemp,format:.number)//
                                    .foregroundStyle(.blue)
                                Text("℃/")
                                    .foregroundStyle(.secondary)
                            }
                            //降水確率:〇〇％
                            HStack{
                                Text("降水確率:")
                                Text(forecastDay.day.dailyChanceOfRain,format:.number)
                                Text("%")
                            }
                            .font(.subheadline)
                            VStack(spacing:0){
                                Image(moonPhaseAssetName(from: forecastDay.astro.moonPhase))
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 28, height: 28)
                            }
                        }
                        .padding()
                        .frame(width:ScreenInfo.width/2
                               ,height:ScreenInfo.height/3)
                        .background(.yellow.opacity(0.3))
                        .clipShape(.rect(cornerRadius:10))
                    }
                }
            }else {
                //　データがない時の表示にする
                HStack{
                    ForEach(0...2, id:\.self){_ in
                        //1日分の天気予報のUI
                        VStack(spacing:5){//各部品の間隔を５に指定
                            //日付(年月日)
                            Text("__年__月__日")
                            //天気アイコン画像
                            Image(systemName: "cloud.sun")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 64, height: 64)
                            //天気の説明(晴れ、曇り等)
                            Text("晴れのち曇り")
                            
                            //最高気温℃/最低気温℃
                            HStack{
                                Text("最高")//
                                Text("℃/")
                                Text("最低")//
                                Text("℃/")
                            }
                            //降水確率:〇〇％
                            HStack{
                                Text("降水確率:")
                                Text("OO")
                                Text("%")
                            }
                        }
                        .padding()
                        .frame(width:ScreenInfo.width/2
                               ,height:ScreenInfo.height/3)
                        .background(.yellow.opacity(0.3))
                        .clipShape(.rect(cornerRadius:10))
                    }
                }
            }
        }
    }
}


#Preview {
    @Previewable @StateObject var weatherVM = WeatherViewModel()
    // 八幡平市大更の緯度・経度
    let lat: Double = 39.91167
    let lon: Double = 141.093459
    
    DailyWeatherView(weatherVM: weatherVM)
        .onAppear {
            weatherVM.request3DaysForecast(lat: lat, lon: lon)
        }
}
