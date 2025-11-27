import 'package:flutter/material.dart';
import '../models/weather.dart';
import 'package:intl/intl.dart';

class ForecastCard extends StatelessWidget {
  final DayForecast day;

  const ForecastCard({super.key, required this.day});

  String getLocalIcon(String text) {
    text = text.toLowerCase();
    if (text.contains("sunny")) return "assets/icons/sun.png";
    if (text.contains("cloud")) return "assets/icons/cloud.png";
    if (text.contains("rain")) return "assets/icons/rain.png";
    if (text.contains("snow")) return "assets/icons/snow.png";
    if (text.contains("storm") || text.contains("thunder"))
      return "assets/icons/storm.png";
    return "assets/icons/mist.png"; // default/fog/mist
  }

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('EEE, d MMM').format(day.date);

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Image.asset(getLocalIcon(day.conditionText), width: 48, height: 48),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dateStr,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(day.conditionText),
                ],
              ),
            ),
            Column(
              children: [
                Text('${day.maxTemp.toStringAsFixed(0)}°',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  '${day.minTemp.toStringAsFixed(0)}°',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
