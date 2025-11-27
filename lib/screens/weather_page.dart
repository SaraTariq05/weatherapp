import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/weather.dart';
import '../widgets/forecast_card.dart';
import '../widgets/loading_error.dart';
import '../utils/storage.dart';

class WeatherPage extends StatefulWidget {
  final String city;
  const WeatherPage({super.key, required this.city});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  bool loading = true;
  String? error;
  CurrentWeather? current;
  List<DayForecast>? forecast;

  @override
  void initState() {
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    setState(() => loading = true);
    try {
      final result = await ApiService.fetchWeather(widget.city);
      current = result["current"];
      forecast = result["forecast"];
      await LocalStorage.saveLastCity(widget.city);
      error = null;
    } catch (e) {
      error = e.toString();
    }
    setState(() => loading = false);
  }

  String getIcon(String text) {
    text = text.toLowerCase();
    if (text.contains("sun")) return "assets/icons/sun.png";
    if (text.contains("cloud")) return "assets/icons/cloud.png";
    if (text.contains("rain")) return "assets/icons/rain.png";
    if (text.contains("snow")) return "assets/icons/snow.png";
    if (text.contains("storm") || text.contains("thunder")) return "assets/icons/storm.png";
    return "assets/icons/mist.png";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.city),
        backgroundColor: Colors.blueAccent,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
          ? LoadingError(message: error, onRetry: fetch)
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ---------- CURRENT WEATHER CARD ----------
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF4FACFE),
                  Color(0xFF00F2FE),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                Text(
                  current!.city,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Image.asset(
                  getIcon(current!.conditionText),
                  width: 100,
                  height: 100,
                ),
                const SizedBox(height: 10),
                Text(
                  "${current!.temperature.toStringAsFixed(0)}°C",
                  style: const TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  current!.conditionText,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "Humidity: ${current!.humidity}%",
                      style: const TextStyle(color: Colors.white),
                    ),
                    Text(
                      "Wind: ${current!.windSpeed} km/h",
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // ---------- Forecast Title ----------
          const Text(
            "3-Day Forecast",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // ---------- Forecast Cards ----------
          ...forecast!.map((f) => ForecastCard(day: f)),
        ],
      ),
    );
  }
}
