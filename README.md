## Weather App - Flutter

## 

## A modern Flutter weather application that allows users to search for cities, view current weather, and see a 3-day forecast. The app also stores search history locally for easy access. The UI features a smooth blue gradient, responsive design, and weather icons.

## 

## Features

## Search current weather by city name

## View a 3-day weather forecast

## Local search history saved using SharedPreferences

## Responsive UI with a gradient background

## Weather icons for sun, cloud, rain, snow, storm, and mist

## Error handling and retry on API failure

## 

## Setup Instructions

## 1\. Prerequisites

## 

## Flutter SDK ≥ 3.0.0

## Android Studio or VS Code

## An API key from your weather service (e.g., WeatherAPI)

## 

## 3\. Install dependencies

## flutter pub get

## 

## 4\. Add API Key

## 

## Open lib/services/api\_service.dart (or wherever your API service is defined).

## 

## Replace the placeholder with your API key:

## 

## class ApiService {

## &nbsp; static const String apiKey = "YOUR\_API\_KEY\_HERE"; // <- Replace this

## &nbsp; static const String baseUrl = "http://api.weatherapi.com/v1";

## 

## &nbsp; static Future<Map<String, dynamic>> fetchWeather(String city) async {

## &nbsp;   final url = Uri.parse("$baseUrl/forecast.json?key=$apiKey\&q=$city\&days=3\&aqi=no\&alerts=no");

## &nbsp;   // ...rest of your code

## &nbsp; }

## }

## 

## 5\. Run the app

## flutter run

## 

## Select your emulator or physical device

## The app will launch, showing the search screen with the weather icon

## 

## 6\. Using the App

## 

## Enter a city name in the search bar.

## Tap Search Weather.

## View current weather and 3-day forecast.

## Scroll down to check search history (if available).

## 

## 7\. Notes

## 

## The app requires an active internet connection to fetch weather data.

## Make sure your API key has sufficient requests per month.

## Assets must be added exactly as in the folder structure, otherwise images will not load.

## 

## 8\. Screens / Navigation

## Search Page: Main entry point with city search and history button.

## Weather Page: Shows current weather and 3-day forecast.

## History Page: Displays previous searched cities (local storage).

## 

