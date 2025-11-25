import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/widgets/tiny_designs_arrangement.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            TinyDesignsArrangement(),
            Padding(
              padding: EdgeInsetsGeometry.fromLTRB(80.w, 180.h, 80.w, 180.h),
              child: Container(
                padding: EdgeInsets.fromLTRB(20.w, 0.h, 20.w, 0.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.r),
                  border: Border.all(
                    width: 0.5,
                    color: Colors.white
                  )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  
                  children: [
                    Image.asset("assets/u2-removebg-preview.png", height: 150.h, 
                    ),
                    SizedBox(height: 10.h,),
                    Text("Breeze", style: GoogleFonts.poppins(
                      color:Colors.white,
                      fontSize: 40.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0
                      ),),
                      SizedBox(height: 5.h),
                    Text("Weather app", style: GoogleFonts.poppins(
                      color:const Color.fromARGB(255, 225, 217, 217),
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w300,
                      ),),
                      SizedBox(height: 20.h),
                    IconButton(onPressed: (){Navigator.pushNamed(context, "/mainpage");},
                     icon: Icon(Icons.arrow_forward),
                      color: Colors.white,
                      style: IconButton.styleFrom(
                      
                      backgroundColor: Colors.blue[800]
                    ),
                    )
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}