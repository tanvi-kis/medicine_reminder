import 'package:flutter/material.dart';

import 'otp_screen.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final _formKey=GlobalKey<FormState>();
  TextEditingController emailController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xffE1EBFC),
        appBar: AppBar(
          backgroundColor: Color(0xffE1EBFC),


        ),

        body: SingleChildScrollView(
          child: Container(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                        child: Image.asset('assets/images/img_2.png',height: 262,width: 262,)
                    ),
                    SizedBox(height: 25,),
                    Text('Forget Password ?',style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.w600),),
                    SizedBox(height: 5,),

                    Text('Enter your email to receive a\n password reset link',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 18),),

                    SizedBox(height: 25,),

                    Text('Enter Email',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),

                    TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                          labelText: 'Email',
                          labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 14)
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty || !value.contains('@')) {
                            return "please enter your valid @ and email ";
                          }
                          return null;
                        }
                    ),
                    SizedBox(height: 50,),


                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => OtpScreen(),));

                            }
                      },
                          child:
                          Text('Send code',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),),
                          style: ElevatedButton.styleFrom(backgroundColor: Color(0xff4E91FC),

                            shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(2)),
                          )
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        )

    );
  }
}
