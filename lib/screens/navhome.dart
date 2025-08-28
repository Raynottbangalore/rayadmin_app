import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/categories.dart';
import 'package:raynottadmin/screens/information.dart';
import 'package:raynottadmin/screens/requests.dart';
import 'package:raynottadmin/screens/superhome.dart';
import 'package:raynottadmin/screens/works.dart';

class Navhome extends StatefulWidget {

  @override
  State<Navhome> createState() => _NavhomeState();
}

class _NavhomeState extends State<Navhome> {
  var currentIndex = 0;
  final pages = [
    Superhome(schools: [], categories: category,),
    Works(),
    Requests(),
    Information()
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: pages[currentIndex],
        bottomNavigationBar:
            BottomNavigationBar(

                backgroundColor: Colors.white70,
                selectedItemColor: Colors.deepOrange.shade800,
                unselectedItemColor: Colors.black,
                currentIndex: currentIndex,
                onTap: (index){
                  setState(() {
                    currentIndex = index;
                  });
                },

                items: [
                  BottomNavigationBarItem(icon: Icon(Icons.home,size: 20.0,),label: "Ranking Lists"),
                  BottomNavigationBarItem(icon: Icon(Icons.work,size: 20.0,),label: "Works"),
                  BottomNavigationBarItem(icon: Icon(Icons.mail,size: 20.0,),label: "Requests"),
                  BottomNavigationBarItem(icon: Icon(Icons.info_outline_rounded,size: 20.0,),label: "Information"),
                ]),
    );
  }
}
