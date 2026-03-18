import 'package:flutter/material.dart';
import 'package:medicine_reminder/auth_module/password_screen.dart';
import 'package:medicine_reminder/auth_module/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
bool _isObscure=true;

  bool?license=false;

  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
        ),
        extendBodyBehindAppBar: true,

        body: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: [

                /// Top Image
                SizedBox(
                  height: 320,
                  width: double.infinity,
                  child: Image.asset('assets/images/bg.jpg', fit: BoxFit.cover,),
                ),

                /// Login Container
                Positioned(
                  top: 266,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),

                    child: Column(
                      children: [

                         SizedBox(height: 30),

                         Text('Welcome back', style: TextStyle(color: Color(0xff383838), fontSize: 24, fontWeight: FontWeight.w600,),),

                         SizedBox(height: 14),

                        Padding(
                          padding:  EdgeInsets.all(25),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              children: [

                                /// Email
                                TextFormField(
                                  controller: emailController,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                                    labelText: 'Email',
                                    labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                                    suffixIcon: Icon(Icons.email_outlined,color: Color(0xffAFB0B6),size: 19,weight: 19,)
                                  ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty ||  !value.contains('@')) {
                                        return "please enter your valid name";
                                      }
                                      return null;
                                    }
                                ),

                                 SizedBox(height: 15),

                                /// Password
                                TextFormField(
                                  controller: passwordController,
                                  obscureText: _isObscure,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),
                                    ),
                                    labelText: 'Password',
                                    labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                                    suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _isObscure=!_isObscure;
                                          });

                                    },
                                        icon: Icon(_isObscure ? Icons.visibility : Icons.visibility_off,color: Color(0xffAFB0B6),size: 19,weight: 19,),
                                    )

                                  ),

                                  validator: (value) {
                                    if(value==null || value.isEmpty){
                                      return 'Please enter valid password';
                                    }
                                    if(value.length<6){
                                      return'Password must be at least 6 characters long';
                                    }
                                    return null;

                                  },
                                ),

                                const SizedBox(height: 10),

                                /// Remember
                                Row(
                                  children: [

                                    Checkbox(
                                      value: license,
                                      onChanged: (value) {
                                        setState(() {
                                          license = value!;
                                        });
                                      },
                                    ),

                                     Text('Remember me', style: TextStyle(fontSize: 12),),

                                     Spacer(),

                                    InkWell(
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => PasswordScreen(),),);
                                      },
                                      child:  Text('Forget Password', style: TextStyle(color: Color(0xff4E91FC),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                 SizedBox(height: 14),

                                /// Login Button
                                SizedBox(
                                  height: 52,
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xff4E91FC),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))


                                    ),
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content:
                                            Center(
                                                child: Text('Login successfully')),
                                              backgroundColor: Colors.green,

                                            ),
                                        );
                                      }

                                    },
                                    child: Text('Login', style: TextStyle(color: Colors.white, fontSize: 18,),),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 7),

                        /// Signup
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Don’t have an account?', style: TextStyle(fontSize: 12),),

                             SizedBox(width: 5),

                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreen(),),);
                              },
                              child:
                              Text('Sign up', style: TextStyle(color: Color(0xff9A3E12),),),
                            ),
                          ],
                        ),

                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )


    );
  }
}
