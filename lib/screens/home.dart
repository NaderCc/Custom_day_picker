import 'package:custom_carousal/widgets/custom_day_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Day Picker",style: TextStyle(fontSize: 30.sp,fontWeight: FontWeight.bold
        ),textAlign: TextAlign.center,),
        backgroundColor: Colors.blueAccent,
      ),
      body:Center(
        child: CustomDayPicker(),
      )
    );

  }
}
