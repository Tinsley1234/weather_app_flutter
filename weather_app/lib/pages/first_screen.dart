import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(CupertinoIcons.umbrella, color: Colors.blue[300], size: 150,),
              SizedBox(height: 50.h,),
              Text("Breeze", style: GoogleFonts.poppins(
                color:Colors.white,
                fontSize: 40.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0
                ),),
              Text("Weather app", style: GoogleFonts.poppins(
                color:const Color.fromARGB(255, 225, 217, 217),
                fontSize: 15.sp,
                fontWeight: FontWeight.w300,
                ),),
                SizedBox(height: 60.h),
              IconButton(onPressed: (){Navigator.pushNamed(context, "/mainpage");},
               icon: Icon(Icons.arrow_forward),
                color: Colors.white,
                style: IconButton.styleFrom(
                
                backgroundColor: Colors.blue[400]
              ),
              )
              
            ],
          ),
        ),
      ),
    );
  }
}