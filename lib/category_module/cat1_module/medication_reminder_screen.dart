import 'package:flutter/material.dart';
import 'package:medicine_reminder/category_module/cat1_module/reminded_screen.dart';

class MedicationReminderScreen extends StatefulWidget {
  const MedicationReminderScreen({super.key});

  @override
  State<MedicationReminderScreen> createState() => _MedicationReminderScreenState();
}

class _MedicationReminderScreenState extends State<MedicationReminderScreen> {
  int? _selectedValue;

  List<Map<String,dynamic>>  medicationList=[
    {"name":"Once a daily ","id":1},
    {"name":"Twice a daily ","id":2},
    {"name":"Three time a daily ","id":3},
    {"name":"As needed","id":4},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        backgroundColor: Color(0xffE1EBFC),

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset('assets/images/img_6.png'),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: Text('How often do you take this \nmedication? ',style: TextStyle(fontSize: 23,fontWeight: FontWeight.w600),),
              ),
              SizedBox(height: 20,),


              ListView.builder(
                itemCount: medicationList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),

                itemBuilder: (context, index) {
                  bool isSelected = _selectedValue == medicationList[index]['id'];
                  return Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                     decoration: BoxDecoration(

                       color: isSelected
                           ? Color(0xffE6F0FA)
                           : Colors.white,
                       borderRadius: BorderRadius.circular(12),
                       border: Border.all(
                         color: isSelected
                             ? Color(0xff356899)
                             : Colors.grey.shade300,
                       ),
                     ),
                     child: RadioListTile(
                       controlAffinity: ListTileControlAffinity.trailing,
                       value: medicationList[index]['id'],
                       groupValue:_selectedValue ,
                       onChanged: (value) {
                         setState(() {
                           _selectedValue=value!;
                         });
                       },
                       title: Text(medicationList[index]['name']),

                     ),
                                       ),
                  );

              },),


              SizedBox(height: 40,),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                    onPressed:_selectedValue == null ? null :  () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>RemindedScreen() ,));
                    },
                    child:
                    Text('Next',style: TextStyle(color: Colors.white ,fontSize: 18,fontWeight: FontWeight.w600),),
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
    );
  }
}
