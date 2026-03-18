import 'package:flutter/material.dart';

import 'cat1_module/category_1_screen.dart';

class TimeScreen extends StatefulWidget {
  const TimeScreen({super.key});

  @override
  State<TimeScreen> createState() => _TimeScreenState();
}

class _TimeScreenState extends State<TimeScreen> {

  int? _selectedValue ;

  List<Map<String,dynamic>> time=[
    {"time":"6:00 am","id":1},
    {"time":"7:00 am","id":2},
    {"time":"8:00 am","id":3},
    {"time":"9:00 am","id":4},
    {"time":"10:00 am","id":5},
    {"time":"11:00 am","id":6},
    {"time":"12:00 am","id":7},
    {"time":"other","id":8},


  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),


      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              SizedBox(
                height: 180,
                child: Center(
                  child: CircleAvatar(
                    radius: 70,
                    backgroundImage: NetworkImage('https://static01.nyt.com/images/2022/04/12/well/07Well-NL-SleepingPills/07Well-NL-SleepingPills-articleLarge.jpg?quality=75&auto=webp&disable=upscale'),
                  ),
                ),
              ),
              Text('What time do you usually take your first\n medication?',style: TextStyle(fontSize: 20),),

              SizedBox(height: 15,),

              ListView.builder(
                itemCount: time.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {

                  bool isSelected = _selectedValue == time[index]['id'];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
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
                      child: RadioListTile<int>(
                        controlAffinity: ListTileControlAffinity.trailing,
                        value: time[index]['id'],
                        groupValue: _selectedValue,
                        onChanged: (value) {
                          setState(() {
                            _selectedValue = value!;
                          });
                        },
                        title: Text(time[index]['time'])

                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 30,),

              InkWell(onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Category1Screen(),));

              },
                  child: Text('Skip',style: TextStyle(color: Colors.brown,fontSize: 18,fontWeight: FontWeight.w600))),

              SizedBox(height: 10,),

              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                    onPressed:_selectedValue == null ? null :  () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => Category1Screen(),));
                 print("Selected time id: $_selectedValue");
                  }, child:
                    Text('Next',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff4E91FC),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))

                    )
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
