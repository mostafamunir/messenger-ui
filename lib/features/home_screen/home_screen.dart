import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:massenger_screen/features/home_screen/widgets/appbar_home.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: SafeArea(
         child: Padding(
           padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 16),
           child: Column(
             children: [
               AppbarHome(),
               SizedBox(height: 12.h),
               TextFormField(
                 onTapOutside: (value){
                   FocusScope.of(context).unfocus();
                 },
                 decoration: InputDecoration(
                     fillColor: Colors.grey.shade200,
                     filled: true,
                     prefixIcon: Icon(Icons.search),
                     hintText: ("Search"),
                     enabledBorder: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(40),
                         borderSide: BorderSide.none
                     ),
                     focusedBorder: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(40),
                         borderSide: BorderSide(color: Colors.black)
                     )
                 ),
               ),
               SizedBox(height: 12.h),
               SizedBox(
                 height: 100.h,
                 child: ListView.separated(
                   scrollDirection: Axis.horizontal
                 ,itemBuilder:(context,index)=>Column(
                   children: [
                     Stack(
                       children: [
                         CircleAvatar(
                           radius: 30.r,
                           backgroundImage: NetworkImage(
                             "https://randomuser.me/api/portraits/women/45.jpg",
                           ),
                         ),
                         Positioned(
                           bottom: 0,
                           right: 5,
                           child: Container(
                             width: 16.w,
                             height: 20.h,
                             decoration: BoxDecoration(
                                 color: Colors.green,
                                 // border: Border.all(color: Colors.green,width: 0),
                                 shape: BoxShape.circle
                             ),
                           ),
                         )
                       ],
                     ),
                     SizedBox(height: 5.h),
                     Text("Mostafa",style: TextStyle(
                       fontWeight: FontWeight.w400,
                       fontSize: 16.sp
                     ),)
                   ],
                 ),itemCount: 15, separatorBuilder: (context,index)=>SizedBox(width: 10.w,)
                   )
               ),
               Expanded(
                 child: ListView.separated(
                     itemBuilder: (context,index){
                   return Row(
                     children: [
                       Stack(
                         clipBehavior: Clip.none,
                         children: [
                           CircleAvatar(
                             radius: 30.r,
                             backgroundImage: const NetworkImage(
                               "https://i.pravatar.cc/300",
                             ),
                           ),

                           Positioned(
                             bottom: -3,
                             right: -8,
                             child: Container(
                               padding: const EdgeInsets.symmetric(
                                 horizontal: 6,
                                 vertical: 2,
                               ),
                               decoration: BoxDecoration(
                                 color: Colors.white,
                                 borderRadius: BorderRadius.circular(10),
                                 border: Border.all(
                                   color: Colors.white,
                                   width: 1.w,
                                 ),
                               ),
                               child:  Text(
                                 "14m",
                                 style: TextStyle(
                                   fontSize: 10.sp,
                                   fontWeight: FontWeight.w600,
                                   color: Colors.black,
                                 ),
                               ),
                             ),
                           ),
                         ],
                       ),




                       SizedBox(width: 12.w),
                       Expanded(
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text("Mostafa Munir",style: TextStyle(
                                 fontSize: 18.sp,
                                 fontWeight: FontWeight.w600
                             ),),
                             Text("Please reply to me Asraful...",style: TextStyle(
                                 fontSize: 14.sp,
                                 fontWeight: FontWeight.w500
                             ),)
                           ],
                         ),
                       ),
                       CircleAvatar(
                           radius: 10.r,
                           backgroundColor: Colors.black12,
                           child: Text("2",style: TextStyle(
                               fontSize: 10.r
                           ),)
                       )
                     ],
                   );
                 }, separatorBuilder: (context,index)=>SizedBox(height: 20.h,), itemCount: 15),
               ),
             ],
           ),
         ),
       ),
    );
  }
}

