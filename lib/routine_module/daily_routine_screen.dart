import 'package:flutter/material.dart';

import '../category_module/cat1_module/category_1_screen.dart';
import '../category_module/time_screen.dart';

class DailyRoutineScreen extends StatefulWidget {
  const DailyRoutineScreen({super.key});

  @override
  State<DailyRoutineScreen> createState() => _DailyRoutineScreenState();
}

class _DailyRoutineScreenState extends State<DailyRoutineScreen> {

  // List<Map<String,dynamic>>detailList=[
  //   {
  //     "image":'assets/images/medicine.png',
  //     "name":'Medicine',
  //     "description":'Add medication and\n track your intake',
  //   },
  //   {
  //     "image":'assets/images/Measurements.png',
  //     "name":'Measurements',
  //     "description":'Log health data and \nmeasurements',
  //   },
  //   {
  //     "image":'assets/images/Acitivities.png',
  //     "name":'Activities',
  //     "description":'Set up reminder for \ndaily habits',
  //   },
  //   {
  //     "image":'assets/images/Mood and symptom.png',
  //     "name":'Mood and symptom',
  //     "description":'Log your mood and any\nunsual symptoms ',
  //   },
  //
  //
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10,),
              Text('Let’s set up your routine',style: TextStyle(fontSize: 26,fontWeight: FontWeight.w600),),
              SizedBox(height: 10,),

              Text('Start by adding one of the options below',style: TextStyle(color: Color(0xff383838),fontWeight: FontWeight.w600,fontSize: 18),),

Container(
  child: Row(
    children: [
      Image.asset('assets/images/medicine.png',height: 60,width: 60,),
      Column(
        children: [
          Text('Medications'),
          Text('')
        ],
      )
    ],
  ),
),

              // ListView.builder(
              //   padding: EdgeInsets.symmetric(vertical: 10),
              //   scrollDirection: Axis.vertical,
              //   itemCount: detailList.length,
              //   shrinkWrap: true,
              //   itemBuilder: (context, index) {
              //     return Padding(
              //       padding: const EdgeInsets.all(18),
              //       child: SizedBox(
              //         height: 130,
              //         width:double.infinity,
              //
              //         ///card=
              //         child: Card(
              //           elevation:4,
              //           shape: OutlineInputBorder(
              //               borderSide: BorderSide(color: Color(0xff000000),width: 2),borderRadius: BorderRadius.circular(18)),
              //           shadowColor: Colors.black,
              //           child:Stack(
              //             children: [
              //               Row(
              //                 children: [
              //                   Padding(
              //                     padding: const EdgeInsets.all(10),
              //                     ///image=
              //                     child: Image.network(detailList[index]['image'],height: 60,width: 60,),
              //                   ),
              //
              //                   ///text=
              //                   Column(
              //                     crossAxisAlignment: CrossAxisAlignment.start,
              //                     children: [
              //                       SizedBox(height: 10,),
              //                       Text(detailList[index]['name'],style: TextStyle(fontSize: 23,fontWeight: FontWeight.w600,
              //                         overflow: TextOverflow.ellipsis,
              //                       )),
              //                       SizedBox(height: 7,),
              //
              //                       Text(detailList[index]['description'],style: TextStyle(fontSize: 18,
              //                         overflow: TextOverflow.ellipsis,
              //                       )),
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //               Positioned(
              //                   top: 9,
              //                   right: 3,
              //                   child:
              //                   TextButton(onPressed: () {
              //                      //Navigator.push(context, MaterialPageRoute(builder: (context) => Category1Screen(category:index),));
              //                     //Navigator.push(context, MaterialPageRoute(builder: (context) => Category1Screen(),));
              //                     Navigator.push(context, MaterialPageRoute(builder: (context) => TimeScreen(),));
              //
              //                   }, child:
              //                   Icon(Icons.add,weight:30,size: 30,color: Colors.black,))
              //               ),
              //             ],
              //           ),
              //         ),
              //       ),
              //     );
              //
              //   },),
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(onPressed: () {},
                    child:
                    Text('All done!',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff4E91FC),
                      shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    )
                ),
              ),

            ],
          ),
        ),
      ),


    );
  }
}
