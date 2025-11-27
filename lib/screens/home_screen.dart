import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/weather.dart';
import '../widgets/forecast_card.dart';
import '../widgets/loading_error.dart';
import '../utils/storage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  bool _loading = false;
  String? _error;
  CurrentWeather? _current;
  List<DayForecast>? _forecast;
  List<String> _history = []; // always non-null

  @override
  void initState() {
    super.initState();
    _loadLastCity();
    _loadHistory();
  }

  Future<void> _loadLastCity() async {
    final last = await LocalStorage.getLastCity();
    if (last != null) {
      _controller.text = last;
      _search(last);
    }
  }

  Future<void> _loadHistory() async {
    final hist = await LocalStorage.getHistory() ?? [];
    setState(() => _history = hist);
  }

  Future<void> _search(String city) async {
    if (city.trim().isEmpty) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await ApiService.fetchWeather(city);
      _current = result["current"];
      _forecast = result["forecast"];
      await LocalStorage.saveLastCity(city);
      await _loadHistory();
    } catch (e) {
      _error = e.toString();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // Convert condition text to local icon asset
  String getLocalIcon(String text) {
    text = text.toLowerCase();
    if (text.contains("sunny")) return "assets/icons/sun.png";
    if (text.contains("cloud")) return "assets/icons/cloud.png";
    if (text.contains("rain")) return "assets/icons/rain.png";
    if (text.contains("snow")) return "assets/icons/snow.png";
    if (text.contains("storm") || text.contains("thunder")) return "assets/icons/storm.png";
    return "assets/icons/mist.png"; // default icon
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // SEARCH BAR
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: "Enter city",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _search(_controller.text),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                  child: const Text("Search"),
                )
              ],
            ),

            // SEARCH HISTORY
            if (_history.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 8),
                height: 35,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _history.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final city = _history[index];
                    return ActionChip(
                      label: Text(city),
                      onPressed: () {
                        _controller.text = city;
                        _search(city);
                      },
                    );
                  },
                ),
              ),

            const SizedBox(height: 12),

            // LOADING
            if (_loading)
              const Expanded(child: Center(child: CircularProgressIndicator())),

            // ERROR MESSAGE
            if (_error != null && !_loading)
              Expanded(
                child: LoadingError(
                  message: _error,
                  onRetry: () => _search(_controller.text),
                ),
              ),

            // WEATHER DATA
            if (_current != null && !_loading && _error == null)
              Expanded(
                child: ListView(
                  children: [
                    // Current Weather Card
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blueAccent, Colors.lightBlueAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            _current!.city,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Image.asset(
                            getLocalIcon(_current!.conditionText),
                            width: 80,
                            height: 80,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${_current!.temperature.toStringAsFixed(0)}°C",
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _current!.conditionText,
                            style: const TextStyle(fontSize: 18, color: Colors.white70),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text("Humidity: ${_current!.humidity}%", style: const TextStyle(color: Colors.white)),
                              Text("Wind: ${_current!.windSpeed} km/h", style: const TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    const Text(
                      "3-Day Forecast",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),

                    // Forecast Cards
                    ..._forecast!.map((f) => ForecastCard(day: f)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
