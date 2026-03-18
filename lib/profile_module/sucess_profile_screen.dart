import 'package:flutter/material.dart';
import 'package:medicine_reminder/profile_module/reminder_tone_screen.dart';

class SucessProfileScreen extends StatefulWidget {
  const SucessProfileScreen({super.key});

  @override
  State<SucessProfileScreen> createState() => _SucessProfileScreenState();
}

class _SucessProfileScreenState extends State<SucessProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(

    ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              SizedBox(height: 40,),
              Center(
                child: Image.asset('assets/images/img_4.png',height: 157,width: 157,),
              ),
              SizedBox(height: 30,),

              Text('Your profile is created!',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w600),),

              SizedBox(height: 40,),

              Text("You've taken the first step toward a \nhealthier you!",style: TextStyle(fontSize: 16),),

              SizedBox(height: 150,),

              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ReminderToneScreen(),));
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

      ),
    );
  }
}
