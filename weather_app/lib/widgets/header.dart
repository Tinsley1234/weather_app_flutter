import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Header extends StatelessWidget {
  final String title;
  final void Function()? ontap;
  final Color? color;
  final double? toppadding;
  final double? containerheight;
  
  const Header({super.key, required this.title, required this.ontap, this.color, this.toppadding, this.containerheight});

  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: EdgeInsets.only(top:toppadding ?? 30.0, bottom: 10),
            child: Container(height: containerheight ??50.h, width: 379.w,
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            color:color?? Colors.transparent,
            child: Row(
              children: [
              InkWell(
                onTap: ontap,
              splashColor: Colors.transparent,
              child: Icon(Icons.arrow_back_ios, color: Colors.white,
              size: 15.sp,)),
              SizedBox(width: 85.w,),
              InkWell(
                radius: 10,
                borderRadius: BorderRadius.circular(10),
                onTap: (){}, 
                splashColor: const Color.fromARGB(255, 75, 73, 73),
                child: Text(title, style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w300,
                  fontSize: 15,
                  color: Colors.white
                ),),
              ),
            
            ],),
            ),
          );
  }
}