import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/API/model_api.dart';

Future<WeatherApi?> fetchweatherdata(String cityName) async{ //String cityName $cityName
    final client = http.Client();

    try{
        final url = Uri.parse("http://api.weatherapi.com/v1/current.json?key=60f6b72ef7ec4f8c9e375134252411&q=$cityName&aqi=no");
        final response = await client.get(url);
        if (response.statusCode == 200){
            final Map<String, dynamic> decoder = jsonDecode(response.body);
            return WeatherApi.fromJson(decoder);
        }else{
            throw Exception("Error: ${response.statusCode}");
        }
    }catch (e){
        throw Exception("Error: $e");
    }
}

//  http://api.weatherapi.com/v1/current.json