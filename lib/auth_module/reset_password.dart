import 'package:flutter/material.dart';

import 'login_screen.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  bool  _isObscure=true;
  bool  _isObscure1=true;

  final _formKey=GlobalKey<FormState>();
  
  TextEditingController passwordController=TextEditingController();
  TextEditingController confirmpasswordController=TextEditingController();
  
  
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
            padding: const EdgeInsets.all(25),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset('assets/images/img_3.png',height: 200,width: 200,),
                  ),
                  SizedBox(height: 20,),
                  Center(
                    child: Text('Create New Password',style: TextStyle(fontSize: 28,fontWeight: FontWeight.w500),),
                  ),
                  SizedBox(height: 30,),
              
                  Text('Password',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20),),
                  SizedBox(height: 7,),

                  
                  TextFormField(
                    controller: passwordController,
                    obscureText: _isObscure1,
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 14),
                      labelText: 'Enter Password',
                      suffixIcon: IconButton(onPressed: () {
                       setState(() {
                         _isObscure1= !_isObscure1;
                       });
                      },
                        icon: Icon(_isObscure1 ? Icons.visibility : Icons.visibility_off,size: 19,weight: 19,color: Color(0xffAFB0B6),),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                    ),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return"please enter your valid name";
                      }
                      {
                        if(value.length<6){
                          return 'Password must be at least 6 characters long';
                        }
                        return null;
                      }
                    },


                  ),
                  SizedBox(height: 15,),
              
                  Text(' Confirm Password',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 20),),
              
                  SizedBox(height: 7,),

                  TextFormField(
                    controller: confirmpasswordController,
                    obscureText: _isObscure,
                    decoration: InputDecoration(
                      labelText: 'Enter Confirm Password',
                      labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 14),
                      suffixIcon: IconButton(onPressed: () {
                       setState(() {
                         _isObscure=!_isObscure;
                       });
                      },
                          icon: Icon(_isObscure ? Icons.visibility : Icons.visibility_off,color: Color(0xffAFB0B6),size: 19,weight: 19,),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                    ),
                    validator: (value) {
                      if(value==null  || value.isEmpty){
                        return "please enter your valid name";
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters long';
                      }
                      return null;

                    },
                  ),

                  SizedBox(height: 50,),
              
                  SizedBox(
                    width: double.infinity,
                    height:52 ,
                    child: ElevatedButton(onPressed: () {
                      if(_formKey.currentState!.validate()){
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Center(
                                child: Text('Password Confirm'),),
                              backgroundColor: Colors.green,
                            ));
                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));


                      }
                    },
                        child:
                        Text('Reset Password',style: TextStyle(color: Colors.white,fontSize: 22,fontWeight: FontWeight.w500),),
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
        ),
      ),

    );
  }
}
