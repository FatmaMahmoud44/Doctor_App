import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../../Model/doctor_model.dart';
import '../../logic/doctors/bloc.dart';
import '../../logic/doctors/states.dart';

class LocationDetails extends StatelessWidget {
  final DoctorModel doctor;
  const LocationDetails({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: Colors.white,
            body: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Practice Place",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),),
                SizedBox(height: 12,),
                Text("${doctor.city.name} , ${doctor.city.governrate.name} " ,
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey
                  ),),
                SizedBox(height: 18,),
                Text("Location Map",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black
                  ),),
                SizedBox(height: 12,),
                Container(
                  width: 327,
                  height: 258,
                  child: Image.asset("assets/Map.png"),)
              ],

            ),
          );

  }
}
