import 'package:flutter/material.dart';

import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isObscure = true;
  bool _isObscure1 = true;



  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  TextEditingController confirmpasswordController=TextEditingController();





  final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        extendBodyBehindAppBar: true,
        body: SingleChildScrollView(
          child:
          SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: [
                SizedBox(
                    height: 320,
                    width: double.infinity,
                    child: Image.asset('assets/images/bg.jpg',fit: BoxFit.cover,)),
                Positioned(
                    top: 266,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                          topRight: Radius.circular(50)
                        )
                      ),
                      child:Column(
                        children: [
                          SizedBox(height: 25,),
                          Text('Create your Account', style: TextStyle(color: Color(0xff383838), fontSize: 24, fontWeight: FontWeight.w600,),),

                          SizedBox(height: 12,),

                          Form(
                            key: _formKey,
                              child: Padding(
                                padding: const EdgeInsets.all(25),
                                child: Column(
                                  children: [

                                    TextFormField(
                                      controller:nameController ,
                                      decoration: InputDecoration(
                                        labelText: 'Name',
                                        labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                                      ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "please enter your valid name";
                                          }
                                          return null;
                                        }
                                    ),
                                    SizedBox(height: 15),

                                    TextFormField(
                                      controller:emailController ,
                                      decoration: InputDecoration(
                                        labelText: 'Email',
                                        labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                                          suffixIcon: Icon(Icons.email_outlined,color: Color(0xffAFB0B6),size: 19,weight: 19,)
                                      ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty ||  !value.contains('@')) {
                                            return "please enter your valid email";
                                          }
                                          return null;
                                        }
                                    ),
                                    SizedBox(height: 15),

                                    TextFormField(
                                      obscureText: _isObscure1,
                                        controller:passwordController ,
                                        decoration: InputDecoration(
                                            labelText: 'Password',
                                            labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                                          suffixIcon: IconButton(onPressed: () {
                                            setState(() {
                                              _isObscure1=!_isObscure1;
                                            });
                                          }, icon: Icon(_isObscure1? Icons.visibility : Icons.visibility_off,color: Color(0xffAFB0B6),size: 19,weight: 19,))
                                        ),
                                        validator: (value) {
                                          if (value == null || value.length<6) {
                                            return "please enter your valid password";
                                          }

                                            if(value.length<6){
                                              return'Password must be at least 6 characters long';

                                          }
                                          return null;
                                        }
                                    ),
                                    SizedBox(height: 15),

                                    TextFormField(
                                      obscureText: _isObscure,
                                        controller:confirmpasswordController ,
                                        decoration: InputDecoration(
                                            labelText: ' Confirm Password',
                                            labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                                            suffixIcon: IconButton(onPressed: () {
                                              setState(() {
                                                _isObscure=!_isObscure;
                                              });
                                            }, icon: Icon(_isObscure ? Icons.visibility : Icons.visibility_off,color: Color(0xffAFB0B6),size: 19,weight: 19,))
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "please enter your valid confirm password";
                                          }
                                          if(value != passwordController.text){
                                            return'';

                                          }
                                          return null;
                                        }
                                    ),
                                    SizedBox(height: 35),

                                    SizedBox(
                                      height: 52,
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xff4E91FC),
                                          shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(2)),

                                        ),
                                        onPressed: (
                                            ) {
                                          if (_formKey.currentState!.validate()) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Center(
                                                  child: Text('Sign in successfully'),),
                                                backgroundColor: Colors.green,
                                              )
                                            );
                                            Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));

                                          }

                                        },
                                        child: Text('Sign up', style: TextStyle(color: Colors.white, fontSize: 18,),),
                                      ),
                                    ),





                                  ],
                                ),
                              ))
                        ],
                      ),

                ),
                )
              ],
            ),
          ),


        )
    );
  }
}
