import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/categories.dart';
import 'package:raynottadmin/dummydata/schools.dart';

class Superhome extends StatefulWidget {
  final List<School> schools;
  final List<Categories> categories;
  const Superhome({super.key, required this.schools, required this.categories});

  @override
  State<Superhome> createState() => _SuperhomeState();
}

class _SuperhomeState extends State<Superhome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(backgroundColor: Colors.transparent,),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.9,
                      crossAxisCount: 2),
                  itemCount: widget.categories.length,
                  itemBuilder: (context,index){
                    final cat = widget.categories[index];
                    return Padding(
                      padding: const EdgeInsets.only(left: 8.0,right: 8.0,top: 10.0),
                      child: GestureDetector(
                        onTap: (){

                        },
                        child: Container(decoration:BoxDecoration(borderRadius: BorderRadius.circular(15),color: cat.color),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(cat.name),
                              SizedBox(height: 5,),
                              Text(cat.num.toString())
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
              Padding(padding: EdgeInsets.only(top: 20.0,left: 20.0,right: 20.0),child:
              Text("Top 10 Schools",style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10.0,right: 10.0,bottom: 25.0),
                child: GridView.builder(
                    shrinkWrap: true, // important for scrolling
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        mainAxisSpacing: 15,
                        crossAxisSpacing: 8,
                        crossAxisCount: 2,
                        childAspectRatio: 0.78),
                    itemCount: schools.length,
                    itemBuilder: (context,index){
                      final school = schools[index];
                      return GestureDetector(
                        onTap: (){
                        //  Navigator.push(context,
                              //MaterialPageRoute(builder: (context) => DetailsPage(schools: school,)));
                        },
                        child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.white,
                            ),
                            child: Column(mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.vertical(top: Radius.circular(16)), // only top corners
                                          child:
                                          Image.asset(school.image,height: 120,width: double.infinity,fit: BoxFit.cover,),
                                        ),
                                        Positioned(top: 10,left: 10,
                                            child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                                                decoration: BoxDecoration(
                                                  color: Colors.yellow,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Text("Admission Open",style: TextStyle(fontSize: 7,color: Colors.black,fontWeight: FontWeight.w500),))),
                                        Positioned(right: 10,top:10,
                                            child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(8),color: Colors.white.withOpacity(0.7)
                                              ),child: Row(
                                              children: [
                                                Icon(Icons.star,color: Colors.deepOrange.shade800,size: 8,),
                                                SizedBox(width: 4,),
                                                Text(school.rating.toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 8),),
                                              ],
                                            ),
                                            )),]
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0,top: 4.0),
                                    child: Text(school.affiliation,style: TextStyle(color: Colors.red,fontSize: 8),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0,top: 2.0),
                                    child:
                                    Text(school.title,style: TextStyle(color: Colors.black,fontSize: 11,fontWeight: FontWeight.w500),),
                                  ),
                                  SizedBox(height: 4,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 5.0),
                                    child: Row(
                                      children: [
                                        Icon(Icons.location_on,color: Colors.orange,size: 13,),
                                        SizedBox(width: 4,),
                                        Text(school.place,style: TextStyle(color: Colors.black,fontSize: 9),),
                                      ],
                                    ),
                                  ), Padding(
                                    padding: const EdgeInsets.only(left: 8.0,top: 4.0),
                                    child:
                                    Text("₹${school.minFee + school.maxFee}",style: TextStyle(color: Colors.black,fontSize: 8),),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 5.0,right: 8.0),
                                    child:
                                    Row(
                                      children: [
                                        ElevatedButton(
                                          onPressed: (){
                                           // Navigator.push(context,
                                             //   MaterialPageRoute(builder: (context) => DetailsPage(schools: schools[index],)));
                                          },
                                          style: ElevatedButton.styleFrom(
                                              padding: EdgeInsets.symmetric(horizontal: 37,vertical: 4),
                                              backgroundColor: Colors.deepOrange.shade800,
                                              foregroundColor: Colors.white,
                                              minimumSize: Size(40, 20),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                                          ), child: Text("View Details",style: TextStyle(fontSize: 8),),
                                        ),
                                        ElevatedButton(
                                          onPressed: (){},style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                            minimumSize: Size(5, 20),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                                        ),
                                          child: Text("Edit",style: TextStyle(fontSize: 9,color: Colors.black),)
                                          ,)
                                      ],
                                    ),
                                  )
                                ]
                            )
                        ),
                      );
                    }),
              ),
            ],
          ),
        ),
      )
    );
  }
}
