import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicine_reminder/profile_module/sucess_profile_screen.dart';


class ProfileCreate extends StatefulWidget {
  const ProfileCreate({super.key});

  @override
  State<ProfileCreate> createState() => _ProfileCreateState();
}

class _ProfileCreateState extends State<ProfileCreate> {
  String? selectedGender;
  String? selectedDob;
  TextEditingController nameController=TextEditingController();
   final  _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE1EBFC),
      appBar:AppBar(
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
                    child: Image.asset('assets/images/img_4.png',height: 157,width: 157,),
                  ),

                  SizedBox(height: 26,),
                  Text('Complete your profile',style: TextStyle(color: Color(0xff383838),fontSize: 26,fontWeight: FontWeight.w600),
                  ),

                  SizedBox(height: 40,),
                  Text('Name',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w600),),

                  SizedBox(height: 9,),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                          labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),
                            label: Text('Name'),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(2),)
                        ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "please enter your valid name";
                        }
                        return null;
                      }

                  ),

                       SizedBox(height: 46,),

                     Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                      Text("Gender",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: Color(0xff383838)),),
                      DropdownButton(
                        hint:  Text("Select",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: Color(0xff383838)),),
                        value: selectedGender,
                        items: ["Male", "Female", "Other"]
                            .map(
                              (e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ),
                        )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedGender = value;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Date of Birth",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),),
                      InkWell(
                        onTap:()async{
                          DateTime? newDate = await
                          showDatePicker(
                            context: context,
                            //initialDate: date,
                            firstDate: DateTime(1999),
                            lastDate: DateTime(2050),

                          );
                          if(newDate==null) return;

                          setState(() =>selectedDob=DateFormat('dd/MM/yyyy').format(newDate));
                        },

                        child:
                        Row(
                          children: [
                            Text(selectedDob!=null?selectedDob!:"Select",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600),),
                            Icon(Icons.arrow_drop_down_rounded ,size: 26,weight: 20,color: Color(0xff383838),)
                          ],
                        ),
                      )

                    ],
                  ),


                  SizedBox(height: 40,),


                  SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: ElevatedButton(onPressed: () {
                      if(_formKey.currentState!.validate()){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SucessProfileScreen(),));

                      }
                      //Navigator.push(context, MaterialPageRoute(builder: (context) => Routine(),));

                    },
                        child:
                        Text('Next',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff4E91FC),
                          shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular( 5)),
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
