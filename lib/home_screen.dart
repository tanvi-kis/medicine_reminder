import 'package:flutter/material.dart';
import 'package:medicine_reminder/profile_module/profile_create.dart';

import 'auth_module/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image:
            AssetImage('assets/images/bg_img.png',),
            fit: BoxFit.fill,
            alignment:Alignment.center ,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(57),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.push(context,MaterialPageRoute(builder: (context) => const LoginScreen(),));
                        },
                        child: const Text('Log in',style: TextStyle(color: Color(0xff0066FF),fontSize: 16,fontWeight: FontWeight.w600),)),
                  ],
                ),
              ),
              const SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset('assets/images/img_1.png',height: 99,width: 100,),
                  Image.asset('assets/images/img.png',height: 68,width: 100,)
                ],
              ),const SizedBox(height: 230,),
              const Center(child: Text('TAKE CONTROL OF YOUR MED',style: TextStyle(color: Colors.white ,fontSize: 22,fontWeight: FontWeight.w700),)),
              const SizedBox(height: 160,),

              Container(
                height: 56,
                width: double.infinity,
                child: ElevatedButton(onPressed: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context) => const ProfileCreate(),));
                }, child: const Text('GET STARTED',style: TextStyle(color: Color(0xff0066FF),fontWeight: FontWeight.w500,fontSize: 14),),
                    style:ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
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
