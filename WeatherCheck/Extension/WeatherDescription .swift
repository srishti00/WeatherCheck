//
//  WeatherDescription .swift
//  WeatherCheck
//
//  Created by srisshar on 18/06/24.
//

import Foundation

struct Weather: Codable {
    let day: WeatherDetails
    let night: WeatherDetails
}

struct WeatherDetails: Codable {
    let description: String
    let image: String
}

class WeatherDescription {
    
    static var sharedDescription = WeatherDescription()
    
    func getWeatherDescription(weatherCode: String, isDay: String) -> [String] {
        // Load JSON data from file
        var description = ""
        var image = ""
        if let weatherData = loadJson(filename: "WeatherCodeDescription") {
            let weatherCode = weatherCode
            let timeOfDay = isDay == "1" ? "day": "night"
            
        if let weatherDescription = getWeatherDescription(for: weatherCode, timeOfDay: timeOfDay, weatherData: weatherData), let weatherImage = getWeatherImage(for: weatherCode, timeOfDay: timeOfDay, weatherData: weatherData) {
                print("Weather Description: \(weatherDescription)")
                description = weatherDescription
                image = weatherImage
            } else {
                print("Weather code not found")
            }
        } else {
            print("Failed to load JSON data")
        }
        return [description, image]
    }
    
    // Function to load JSON from a file
    private func loadJson(filename fileName: String) -> [String: Weather]? {
        if let url = Bundle.main.url(forResource: fileName, withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                let jsonData = try decoder.decode([String: Weather].self, from: data)
                return jsonData
            } catch {
                print("Error reading or decoding file: \(error)")
            }
        }
        return nil
    }

    // Function to get weather description
    private func getWeatherDescription(for code: String, timeOfDay: String, weatherData: [String: Weather]) -> String? {
        guard let weather = weatherData[code] else {
            return nil
        }
        if timeOfDay == "day" {
            return weather.day.description
        } else if timeOfDay == "night" {
            return weather.night.description
        } else {
            return nil
        }
    }
    
    private func getWeatherImage(for code: String, timeOfDay: String, weatherData: [String: Weather]) -> String? {
        guard let weather = weatherData[code] else {
            return nil
        }
        if timeOfDay == "day" {
            return weather.day.image
        } else if timeOfDay == "night" {
            return weather.night.image
        } else {
            return nil
        }
    }
    
}


