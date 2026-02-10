import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppbarHome extends StatelessWidget {
  const AppbarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
      CircleAvatar(
        radius: 25.r,
        backgroundColor:
        Colors.grey.shade200,
        child:
        Icon(Icons.list_outlined,color: Colors.black,),
      ),
      SizedBox(width: 18.w),
      Expanded(
        child: Text("Chats",style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 28.sp,
            color: Colors.black
        ),),
      ),
      CircleAvatar(
      radius: 25.sp,
        backgroundColor: Colors.grey.shade200,
        child:
        Icon(Icons.camera_alt,color: Colors.black)
        ,),
      SizedBox(width: 18.w),
      CircleAvatar(radius: 25.r,
          backgroundColor: Colors.grey.shade200,
          child:
          Icon(Icons.edit,color: Colors.black)),
    ],);
  }
}
