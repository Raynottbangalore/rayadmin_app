import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/students_info.dart';
import 'package:raynottadmin/screens/info2.dart';
class Information extends StatefulWidget {
  const Information({super.key});

  @override
  State<Information> createState() => _InformationState();
}

class _InformationState extends State<Information> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0,),
              child: Text("Student Information's",style: TextStyle(fontSize: 21),),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                itemCount: studentsinfo.length,
                  itemBuilder: (context,index){
                  final sinfo = studentsinfo[index];
                 return ListTile(
                    leading: CircleAvatar(backgroundImage: AssetImage(sinfo.image),radius: 25,),
                    title: Text(sinfo.name,style: TextStyle(color: Colors.black),),
                    subtitle: Text(sinfo.schoolname,maxLines: 2,),
                    trailing: ElevatedButton(style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 1,horizontal: 15)
                    ),
                        onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> Info2(student: sinfo)));
                    }, child: Text("View details",style: TextStyle(fontSize: 12),))
                  );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
