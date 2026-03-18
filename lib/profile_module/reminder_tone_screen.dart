import 'package:flutter/material.dart';
import 'package:medicine_reminder/profile_module/routine_screen.dart';

class ReminderToneScreen extends StatefulWidget {
  const ReminderToneScreen({super.key});

  @override
  State<ReminderToneScreen> createState() => _ReminderToneScreenState();
}

class _ReminderToneScreenState extends State<ReminderToneScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  SizedBox(height: 50,),

        ///image=
                  SizedBox(
                    height: 220,
                    child: CircleAvatar(
                      radius: 120,
                      backgroundImage: NetworkImage('https://img.freepik.com/premium-vector/purple-analogue-vintage-alarm-clock-morning-reminder-deadline-notification-d-icon-vector_92753-5274.jpg',),
                      //backgroundColor: Colors.transparent,
                    ),
                  ),

                  SizedBox(height: 30,),
                   Text('Pick your reminder tone',style: TextStyle(color: Colors.black,fontSize: 27,fontWeight: FontWeight.w800),),
                ],
              ),
            ),
            SizedBox(height: 20,),

            Text("For what matters most, choose a sound \n you won't ignore.",style: TextStyle(fontSize: 18,),),
            SizedBox(height: 60,),
            Container(
              height: 55,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
              child:Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text('Sound',style: TextStyle(color: Color(0xffAFB0B6),fontSize: 16),),
                    // Text('Sound',style: TextStyle(color: Color(0xffAFB0B6),fontSize: 16),)

                  ],
                ),
              ),
            ),
            SizedBox(height: 5,),
            Text('You can always change this later',style: TextStyle(color: Color(0xffAFB0B6)),),

            SizedBox(height: 60,),

            SizedBox(
              height: 52,
              width: double.infinity,
              child: ElevatedButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => RoutineScreen(),));
              },
                  child: Text('Contine',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff4E91FC),
                    shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  )
              ),
            )
          ],
        ),
      ),

    );
  }
}
