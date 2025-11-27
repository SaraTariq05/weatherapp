import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class ApiService {
  static const String apiKey = "93e3e644aacd40f2bdd40735252111"; // <<< REPLACE WITH YOUR WEATHERAPI KEY
  static const String baseUrl = "http://api.weatherapi.com/v1";

  static Future<Map<String, dynamic>> fetchWeather(String city) async {
    final url =
        "$baseUrl/forecast.json?key=$apiKey&q=$city&days=4&aqi=no&alerts=no";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("City not found or API error");
    }

    final data = json.decode(response.body);

    final current = CurrentWeather.fromJson(data);
    final List<dynamic> forecastList = data["forecast"]["forecastday"];

    final forecast = forecastList
        .map((day) => DayForecast.fromJson(day))
        .toList()
        .skip(1) // skip today → next 3 days
        .toList();

    return {
      "current": current,
      "forecast": forecast,
    };
  }
}
