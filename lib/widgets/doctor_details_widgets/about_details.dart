
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../Model/doctor_model.dart';

class AboutDetails extends StatelessWidget {
  final DoctorModel doctor;
  const AboutDetails({super.key, required this.doctor, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: Colors.white,
            body: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("About me",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),),
                SizedBox(height: 12,),
                Text(
                  "Dr. ${doctor.name} is the top most ${doctor.specialization.name} specialist in Christ Hospital at London. ${doctor.description}",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
                SizedBox(height: 24,),
                Text("Working Time",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),),
                SizedBox(height: 12,),
                Text("Monday - Friday, ${doctor.startTime} - ${doctor.endTime}",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
                SizedBox(height: 24,),
                Text("STR",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),),
                SizedBox(height: 12,),
                Text("4726482464",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
                SizedBox(height: 24,),
                Text("Pengalaman Praktik",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),),
                SizedBox(height: 12,),
                Text("RSPAD Gatot Soebroto",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black
                  ),),
                SizedBox(height: 4,),
                Text("2017 - sekarang",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
              ],

            ),
          );

  }
}
