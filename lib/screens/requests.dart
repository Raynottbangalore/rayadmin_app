import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/colleges.dart';
import 'package:raynottadmin/screens/reg_inst.dart';

class Requests extends StatefulWidget {
  const Requests({super.key});

  @override
  State<Requests> createState() => _RequestsState();
}

class _RequestsState extends State<Requests> {
  int requestcount = 5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // appBar: AppBar(backgroundColor: Colors.transparent,),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        Padding(padding: EdgeInsets.only(top: 60.0,left: 20.0,right: 10.0),child:
            Text("Requests",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),)
        ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0,left: 20.0,right: 15.0),
              child: Stack(alignment: Alignment.topRight,
                children: [
                  GestureDetector(
                    onTap: (){

                    },
                    child:
                Container(height: 150,
                  width: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.green.withOpacity(0.2)
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Requests by Admins",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Text("Tap to view the requests",style: TextStyle(fontSize: 14),)
                    ],
                  ),
                ),
                  ),if (requestcount > 0)
                    Positioned(top: 10,right: 10,
                      child: CircleAvatar(backgroundColor: Colors.deepOrange.shade600,radius: 15,
                      child: Center(child: Text("$requestcount",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),))
      ]
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20.0,left: 20.0,right: 15.0),
              child: Stack(alignment: Alignment.topRight,
                  children: [
                    GestureDetector(
                      onTap: (){

                      },
                      child:
                      Container(height: 150,
                        width: 400,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.red.withOpacity(0.2)
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Requests by Agents",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Text("Tap to view the requests",style: TextStyle(fontSize: 14),)
                          ],
                        ),
                      ),
                    ),if (requestcount > 0)
                      Positioned(top: 10,right: 10,
                          child: CircleAvatar(backgroundColor: Colors.deepOrange.shade600,radius: 15,
                            child: Center(child: Text("$requestcount",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),))
                  ]
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0,left: 20.0,right: 15.0),
              child: Stack(alignment: Alignment.topRight,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> RegInst(colleges: collegelist)));
                      },
                      child:
                      Container(height: 150,
                        width: 400,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.blue.withOpacity(0.2)
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Registered Institutions",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Text("Tap to view the requests",style: TextStyle(fontSize: 15),)
                          ],
                        ),
                      ),
                    ),if (requestcount > 0)
                      Positioned(top: 10,right: 10,
                          child: CircleAvatar(backgroundColor: Colors.deepOrange.shade600,radius: 15,
                            child: Center(child: Text("$requestcount",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),))
                  ]
              ),
            )
          ],
        ),
      )
    );
  }
}
