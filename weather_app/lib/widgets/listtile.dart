import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Listtile extends StatelessWidget {
  final String country;
  final void Function()? leadtopage;
  const Listtile({super.key, required this.country, this.leadtopage });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 10.h),
      child: ListTile(
        onTap: leadtopage,
        contentPadding: EdgeInsets.symmetric(horizontal:20.w),
        minTileHeight: 50.h,
        leading: Icon(Icons.donut_large, color: Colors.grey, size: 30.sp,),
        title: Text(
          country,  style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 18,
          color: Colors.white
          ),),
        tileColor: const Color.fromARGB(255, 36, 44, 47),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8.r)
        ),
      ),
    );
  }
}