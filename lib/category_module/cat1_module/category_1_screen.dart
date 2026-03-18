import 'package:flutter/material.dart';

import 'medication_reminder_screen.dart';

class Category1Screen extends StatefulWidget {
  const Category1Screen({super.key});

  @override
  State<Category1Screen> createState() => _Category1ScreenState();
}

class _Category1ScreenState extends State<Category1Screen> {

  final _formKey=GlobalKey<FormState>();

  int? _selectedValue ;

  List<Map<String,dynamic>> medicine = [
    {"name":"IU","id":1},
    {"name": "ampoules(s)","id":2},
    {"name": "application(s)","id":3},
    {"name": "capsule(s)","id":4},
    {"name": "drop(s)","id":5},
    {"name": "gram(s)","id":6},
    {"name": "injection(s)","id":7},
    {"name": "milligrams(s)","id":8},
    {"name": "injection(s)","id":9},
    {"name": "mm","id":10},
    {"name": "packet(s)","id":11},

    // "capsule(s)",
    // "drop(s)",
    // "gram(s)",
    // "injection(s)",
    // "milligrams(s)",
    // "milliliter(s)",
    // "mm",
    // "packet(s)",
    // "pill(s)",
    // "portion(s)",
    // "puff(s)",
    // "spray(s)",
    // "suppository(ies)",
    // "tablespoon(s)",
    // "unit(s)",
    // "vaginal capsules(s)",
    // "vaginal suppository(ies)",
    // "vaginal tablet(s)",
    // "ug",
  ];

  TextEditingController nameController=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: SingleChildScrollView(
        child: Container(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Center(
                      child: Image.asset('assets/images/img_6.png')),
                  SizedBox(height: 32,),
                  Text('What medication do you want to add to\nTreatment?',
                    style: TextStyle(color: Color(0xff383838),fontSize: 20,fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 67,),

                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      labelStyle: TextStyle(color: Color(0xffAFB0B6),fontSize: 15),

                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(7),),
                    ),
                    validator: (value) {
                      if(value==null || value.isEmpty){
                        return"please enter valid name";
                      }
                      return null;

                    },
                  ),

                  SizedBox(height: 10,),

                  SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: ElevatedButton(
                        child:
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Unit',style: TextStyle(color: Colors.black),),
                            Text(
                              _selectedValue == null
                                  ? "Select Unit"
                                  : medicine.firstWhere(
                                      (e) => e['id'] == _selectedValue)['name'],
                            ),
                          ],
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        ),


                        onPressed:(){
                          showDialog(context: context,
                              builder: (BuildContext context){
                            return AlertDialog(
                              title: Text(" Unit"),

                              content: SizedBox(
                                height: 500 ,
                                width:300,
                                child: ListView.builder(
                                  itemCount: medicine.length,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    return RadioListTile<int>(
                                      controlAffinity: ListTileControlAffinity.trailing,

                                      value: medicine[index]['id'],
                                      groupValue: _selectedValue,
                                      onChanged:(value) {
                                        setState(() {
                                          _selectedValue = value!;
                                        });
                                        Navigator.pop(context);
                                      } ,
                                      title: Text(medicine[index]['name']),

                                    );

                                },
                                ),
                              ),

                            );
                        }
                        );
                        },
                    ),
                  ),

                  SizedBox(height: 30,),

                  SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: _selectedValue == null ? null : () {
                      if(_formKey.currentState!.validate()){
                        Navigator.push(context, MaterialPageRoute(builder: (context) =>MedicationReminderScreen (),));

                      }


                    },
                      child: Text('Next',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff4E91FC),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))

                        )
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),


    );
  }
}
