import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ContainerBox extends StatelessWidget {
  final String mainContent;
  final String body;
  const ContainerBox({super.key, required this.mainContent, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical:15.h, horizontal: 15.h),
       decoration:  BoxDecoration(
      borderRadius: BorderRadius.circular(10.r),
    color: const Color.fromARGB(255, 36, 44, 47),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(mainContent,
          style: GoogleFonts.poppins(
          color:Color.fromARGB(255, 177, 174, 174),
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
          ),),

          Spacer(),

        Text(body,
          style: GoogleFonts.poppins(
          color:Color.fromARGB(255, 255, 255, 255),
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          wordSpacing: 2,
          letterSpacing: 1.0
          ),)
      ],
    ),
  );
  }
}