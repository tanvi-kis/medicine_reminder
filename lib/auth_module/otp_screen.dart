import 'package:flutter/material.dart';
import 'package:medicine_reminder/auth_module/reset_password.dart';
import 'package:pinput/pinput.dart';


class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xffE1EBFC),
        appBar: AppBar(
          backgroundColor: Color(0xffE1EBFC),


        ),

        body:
        SingleChildScrollView(
          child: Container(
            child:
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child:
                    Image.asset('assets/images/img_3.png',height: 262,width: 262,),
                  ),
                  SizedBox(height: 50,),
                  Center(
                      child: Text('Enter OTP!',style: TextStyle(color: Colors.black,fontSize: 28,fontWeight: FontWeight.w600),)
                  ),
                  SizedBox(height: 10,),
                  Text('Enter code shred on your email.',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),

                  SizedBox(height: 30,),

                  Pinput(
                    length: 4,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    defaultPinTheme: PinTheme(
                        height: 59,
                        width: 77,
                        decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            borderRadius: BorderRadius.circular(11),
                            //color: Color(0xffA6A2A2),
                            border: Border.all(color: Color(0xffA6A2A2),width: 1)
                        )
                    ),

                  ),

                  SizedBox(height: 100,),

                  SizedBox(
                    height: 52,
                    width: 340,
                    child: ElevatedButton(onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ResetPassword(),));


                    }, child:
                    Text('Verify',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 18),),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff4E91FC),
                          shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(5))
                      ),
                    ),

                  )

                ],

              ),
            ),
          ),

        )

    );
  }
}
