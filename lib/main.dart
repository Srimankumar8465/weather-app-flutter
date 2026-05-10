import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  TextEditingController cityController = TextEditingController();

  String temperature = "";
  String weather = "";
  String humidity = "";
  String windSpeed = "";

  Future<void> getWeather(String city) async {

    String apiKey = "63ff09b087630e0ba0a933b67a251d8d";

    String url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      var data = jsonDecode(response.body);

      setState(() {
        temperature = data['main']['temp'].toString();
        weather = data['weather'][0]['main'];
        humidity = data['main']['humidity'].toString();
        windSpeed = data['wind']['speed'].toString();
      });

    } else {

      setState(() {
        temperature = "City not found";
        weather = "";
        humidity = "";
        windSpeed = "";
      });

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(

        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/images/weather_bg.png",
            ),
            fit: BoxFit.cover,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Text(
                "Weather App",
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              TextField(
                controller: cityController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white70,

                  hintText: "Enter city name",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(

                onPressed: () {
                  getWeather(cityController.text);
                },

                child: Text("Get Weather"),
              ),

              SizedBox(height: 40),

              Text(
                "Temperature: $temperature °C",
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Weather: $weather",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Humidity: $humidity %",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              Text(
                "Wind Speed: $windSpeed m/s",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}