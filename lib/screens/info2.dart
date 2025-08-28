import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/students_info.dart';

class Info2 extends StatefulWidget {
  final Students student;
  const Info2({super.key, required this.student});

  @override
  State<Info2> createState() => _Info2State();
}

class _Info2State extends State<Info2> {
  @override
  Widget build(BuildContext context) {
    final stdnt = widget.student;
    return Scaffold(backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(
        child: Column(mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(height: 280,width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                image:DecorationImage(image: AssetImage("assets/images/bg.jpg"),fit: BoxFit.cover),
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20,),
                  Text("Profile",style: TextStyle(fontSize: 18),),
                  SizedBox(height: 7,),
                   CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage(stdnt.image),
                  ),
                  SizedBox(height: 10),
                   Text(
                    stdnt.name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    stdnt.num.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            Padding(padding: EdgeInsets.only(left: 15.0,right: 15.0,top: 10.0,bottom: 10.0),child:
            Card(shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),color: Colors.white,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12.0,left: 15.0),
                    child: Text("General",style: TextStyle(fontSize: 19),),
                  ),
                         ListTile(
                          title: Text("Mother Name"),
    subtitle: Text(stdnt.mname),
                        ),

                  ListTile(
                    title: Text("Father Name"),
                    subtitle: Text(stdnt.fname),
                  ),
                  ListTile(
                    title: Text("School Name"),
                    subtitle: Text(stdnt.schoolname),
                  ),
                  ListTile(
                    title: Text("Class"),
                    subtitle: Text(stdnt.classname),
                  ),
                  ListTile(
                    title: Text("Contact number"),
                    subtitle: Text("+91 ${stdnt.num.toString()}"),
                  )
                ],
                  )

              ),
            )],
        ),
      ),
    );
  }
}
