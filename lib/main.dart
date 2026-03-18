import 'package:flutter/material.dart';
import 'package:medicine_reminder/routine_module/daily_routine_screen.dart';

import 'home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Flutter Demo',
      //home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home: DailyRoutineScreen(),
      //home: DailyRoutineScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void initState(){       ///fuction
    super.initState();
    Future.delayed(Duration(seconds: 5),(){
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
    }
    );

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        color: Color(0xff4E91FC),

        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/img_1.png',height: 100,width: 50,),
              SizedBox(width: 10,),
              Image.asset('assets/images/img.png',height: 50,width: 50,)
            ],
          ),

        ),
      ),

    );
  }
}
