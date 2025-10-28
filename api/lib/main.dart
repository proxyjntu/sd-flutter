import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MaterialApp(home: WeatherScreen(), debugShowCheckedModeBanner: false));
}

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Map<String, dynamic>? weatherData;

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?latitude=17.3850&longitude=78.4867&current_weather=true',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      setState(() {
        weatherData = decoded['current_weather'];
      });
    } else {
      print('Failed to fetch weather');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hyderabad Weather')),
      body: weatherData == null
          ? Center(child: CircularProgressIndicator())
          : Center(
              child: Card(
                elevation: 6,
                margin: EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.wb_sunny, size: 60, color: Colors.orange),
                      SizedBox(height: 16),
                      Text(
                        'Temperature: ${weatherData!['temperature']}°C',
                        style: TextStyle(fontSize: 22),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Wind Speed: ${weatherData!['windspeed']} km/h',
                        style: TextStyle(fontSize: 18),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Time: ${weatherData!['time']}',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
