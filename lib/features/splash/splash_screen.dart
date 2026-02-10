import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:massenger_screen/features/home_screen/home_screen.dart';


class TaskiSplash extends StatefulWidget {
  const TaskiSplash({super.key});



  @override
  State<TaskiSplash> createState() => _TaskiSplashState();
}

 class _TaskiSplashState extends State<TaskiSplash> {

  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),(){

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context)=>HomeScreen()));

    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Lottie.asset("assets/splash.json"),
            Text("Taskati",style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold
            ),),
            Text("it's time to get organized",style: TextStyle(
                fontSize: 17.sp),)

          ],
        ),
      ) ,);
  }
}
