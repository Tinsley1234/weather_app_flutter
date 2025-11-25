import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather_app/pages/air_conditions.dart';
import 'package:weather_app/widgets/container_list.dart';
import 'package:weather_app/widgets/header.dart';
import 'package:weather_app/widgets/listtile.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.black,
      body: Stack(
        children: [
          Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Header(title: "Countries", color: Colors.black, toppadding: 0.h, containerheight: 80.h,
              ontap: (){Navigator.popAndPushNamed(context, "/firstpage");}),
          
              Expanded(
                child: ListView.builder(
                  itemCount:pagedata.length,
                  itemBuilder: (context, index){
                    final items = pagedata[index];
                    return Listtile(
                      country: items["title"],
                     leadtopage: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage(countryName: '${items["title"]}',)));}, 
                     );
              }))
              
            ]
          ),
              ),
        ],
      ));
  }
}