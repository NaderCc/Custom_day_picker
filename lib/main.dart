import 'package:custom_carousal/screens/home.dart';
import 'package:custom_carousal/widgets/day_picker_cubit.dart' ;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // لا تنسى الـ import ده

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(506, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        // بنحط الـ Provider هنا عشان يكون "فوق" الـ MaterialApp
        return BlocProvider(
          create: (context) => DayPickerCubit(),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Day Picker App',
            home: child,
          ),
        );
      },
      child: const Home(),
    );
  }
}