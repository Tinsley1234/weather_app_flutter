import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/API/weather_api_call.dart';
import 'package:weather_app/API/model_api.dart';
import 'package:weather_app/widgets/container.dart';
import 'package:weather_app/widgets/header.dart';

class HomePage extends StatefulWidget {
  final String countryName; 
  const HomePage({super.key, required this.countryName});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  late Future<WeatherApi?> weatherData = fetchweatherdata(widget.countryName);
  @override
  void initState() {
    super.initState();
    weatherData = fetchweatherdata(widget.countryName);
  }

  Future<void> refreshApi() async{
    setState(() {
      weatherData = fetchweatherdata(widget.countryName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: Padding(
          padding: EdgeInsets.only(top: 0.h, bottom: 10.h, left: 20.w, right: 20.w),
          child: Column(
            children: [
              Header(title: "Air Conditions", ontap: () { Navigator.popAndPushNamed(context, "/mainpage"); },),
              SizedBox(height: 20.h,),
              Expanded(
                child: FutureBuilder(future: weatherData , 
                builder: (BuildContext context, AsyncSnapshot<WeatherApi?> snapshot){
                   if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(color: Colors.white));
                    } else if (snapshot.hasError) {
                      return Center(
                          child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white)),
                      );
                    } else if (snapshot.hasData && snapshot.data != null) {
                      final WeatherApi weather = snapshot.data!;
                      num temp = weather.current?.tempC ?? 0;
                      List containerData = [
                      {
                        "name": "UV INDEX",
                        "value": "${weather.current?.uv}"
                      },
                      {
                        "name": "WIND",
                        "value": "${weather.current?.windKph}km/h"
                      },
                      {
                        "name": "HUMIDITY",
                        "value": "${weather.current?.humidity}%"
                      }, 
                      {
                        "name": "Visibility",
                        "value": "${weather.current?.visKm}km"
                      }
                    ]; 
                  return  Column(
                    children: [
                      
                      InkWell(
                        onTap: refreshApi,
                        child: Text("${weather.location}", style: GoogleFonts.poppins(
                          color:Colors.white,
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,),
                      ),
                  
                      SizedBox(height: 10.h,),
                  
                      Text("Weather condition: ${weather.current?.condition?.text}", style: GoogleFonts.poppins(
                        color:const Color.fromARGB(255, 171, 168, 168),
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w300,
                        wordSpacing: 2,
                        letterSpacing: 1.0
                        ),),
                      
                      SizedBox(height: 50.h,),

                      
                  
                      if (temp >=30) ...[ 
                        Icon(Icons.sunny, color: Colors.amber, size: 140.sp,),
                        ]
                      else Icon(Icons.cloud, color: Colors.grey, size: 140.sp,),

                      SizedBox(height: 25.h,),
                      
                      Text("${weather.current?.tempC}°", style: GoogleFonts.macondo( //31°
                        color:Color.fromARGB(255, 255, 255, 255),
                        fontSize: 50.sp,
                        fontWeight: FontWeight.w500,
                        wordSpacing: 2,
                        letterSpacing: 1.0
                        ),),
                  
                      SizedBox(height: 20.h,),
                      
                  
                        Expanded(
                          child: GridView.builder(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                            crossAxisSpacing: 10.0,
                            mainAxisSpacing: 10.0,
                            childAspectRatio: 1.8,), 
                            itemCount: containerData.length,
                            itemBuilder: (context, index){
                            final item = containerData[index];
                            return ContainerBox(mainContent: item["name"], body: item["value"]);}),
                        )
                      ]
                  );
                    } else {
                          return const Center(child: Text('No Weather Data Found', style: TextStyle(color: Colors.white)));
                        }
                }
                ),
              )
            ],
          ),
        ),

      );
  }
}
