import 'package:flutter/material.dart';

import '../routine_module/daily_routine_screen.dart';

class RoutineScreen extends StatefulWidget {
  const RoutineScreen({super.key});

  @override
  State<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body:
      Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 50,),
            Center(
              child: Column(
                children: [
                  SizedBox(
                    height: 220,
                    child: CircleAvatar(
                      radius: 120,
                      backgroundImage: AssetImage('assets/images/routine.png',),
                    ),
                  ),
                  SizedBox(height: 30,),

                  Text("Let's set up your \nhealthy routine!",style: TextStyle(fontSize: 27,fontWeight: FontWeight.w800),)
                ],
              ),
            ),
            SizedBox(height: 30,),

            Text("whether it's taking your medication,or\n remembering to drink more water,timely \n reminders will help you stay consistent and feel\n more in control.",style: TextStyle(fontSize: 16),),

            SizedBox(height: 70,),
            SizedBox(
              height: 52,
              width: double.infinity,
              child: ElevatedButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => DailyRoutineScreen(),));
              },
                  child: Text("I'm ready!",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),),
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
