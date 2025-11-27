import 'package:flutter/material.dart';
import '../utils/storage.dart';
import 'weather_page.dart';


class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});


  @override
  State<HistoryPage> createState() => _HistoryPageState();
}


class _HistoryPageState extends State<HistoryPage> {
  List<String> history = [];


  @override
  void initState() {
    super.initState();
    load();
  }


  Future<void> load() async {
    history = await LocalStorage.getHistory();
    setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search History"),
        backgroundColor: Colors.blueAccent,
      ),
      body: history.isEmpty
          ? const Center(child: Text("No history"))
          : ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, i) {
          final city = history[i];
          return ListTile(
            title: Text(city),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WeatherPage(city: city),
                ),
              );
            },
          );
        },
      ),
    );
  }
}