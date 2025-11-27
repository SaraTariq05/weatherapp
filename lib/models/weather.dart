class CurrentWeather {
  final String city;
  final double temperature;
  final String conditionText;
  final String conditionIcon;
  final int humidity;
  final double windSpeed;

  CurrentWeather({
    required this.city,
    required this.temperature,
    required this.conditionText,
    required this.conditionIcon,
    required this.humidity,
    required this.windSpeed,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      city: json["location"]["name"],
      temperature: json["current"]["temp_c"].toDouble(),
      conditionText: json["current"]["condition"]["text"],
      conditionIcon: "https:${json["current"]["condition"]["icon"]}",
      humidity: json["current"]["humidity"],
      windSpeed: json["current"]["wind_kph"].toDouble(),
    );
  }
}

class DayForecast {
  final DateTime date;
  final String conditionText;
  final String conditionIcon;
  final double maxTemp;
  final double minTemp;

  DayForecast({
    required this.date,
    required this.conditionText,
    required this.conditionIcon,
    required this.maxTemp,
    required this.minTemp,
  });

  factory DayForecast.fromJson(Map<String, dynamic> json) {
    return DayForecast(
      date: DateTime.parse(json["date"]),
      conditionText: json["day"]["condition"]["text"],
      conditionIcon: "https:${json["day"]["condition"]["icon"]}",
      maxTemp: json["day"]["maxtemp_c"].toDouble(),
      minTemp: json["day"]["mintemp_c"].toDouble(),
    );
  }
}
