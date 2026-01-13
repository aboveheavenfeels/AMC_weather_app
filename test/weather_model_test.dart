import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';


void main() {
  group('Weather Model Test', () {
    test('should return a valid Weather model from Manila OpenWeatherMap JSON', () {
      // 1. Arrange: Realistic Manila JSON response from OpenWeatherMap API
      final Map<String, dynamic> jsonMap = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 31.2,
          "feels_like": 35.5,
          "temp_min": 30.0,
          "temp_max": 32.5,
          "pressure": 1010,
          "humidity": 65
        },
        "visibility": 10000,
        "wind": {"speed": 3.6, "deg": 240},
        "clouds": {"all": 75},
        "dt": 1705120000,
        "sys": {
          "type": 1,
          "id": 7905,
          "country": "PH",
          "sunrise": 1705098000,
          "sunset": 1705139000
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call the fromJson method
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: Verify the data matches the JSON
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 31.2);
      expect(weather.mainCondition, 'Clouds');
    });

    test('should correctly parse temperature when it is an integer in JSON', () {
      // API sometimes returns 31 instead of 31.0
      final Map<String, dynamic> jsonMap = {
        "weather": [
          {"main": "Rain"}
        ],
        "main": {"temp": 31},
        "name": "Manila",
      };

      final weather = Weather.fromJson(jsonMap);

      expect(weather.temperature, 31.0);
      expect(weather.mainCondition, 'Rain');
    });
  });
}