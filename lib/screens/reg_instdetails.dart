import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/colleges.dart';

class RegInstdetails extends StatefulWidget {
  final Colleges colleges;
  const RegInstdetails({super.key, required this.colleges});

  @override
  State<RegInstdetails> createState() => _RegInstdetailsState();
}

class _RegInstdetailsState extends State<RegInstdetails> {
  @override
  Widget build(BuildContext context) {
    final clg = widget.colleges;
    return Scaffold(
       appBar: AppBar(
         leading: IconButton(onPressed: ()=>
           Navigator.pop(context),
             icon: Icon(Icons.arrow_back_rounded)),
       ),body: SingleChildScrollView(
      child: Column(
        children: [
          Container(height: 260,width: double.infinity,
            decoration:  BoxDecoration(image: DecorationImage(image: AssetImage(widget.colleges.image),fit: BoxFit.cover)),
          ),
      Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Container(padding: EdgeInsets.symmetric(horizontal: 12,vertical: 2),
                       decoration: BoxDecoration(color: Colors.orange.shade100,
                       borderRadius: BorderRadius.circular(10),
                     ),child: Text(clg.type,style: TextStyle(fontSize: 12),),),
                     Row(
                       children: [
                         Icon(Icons.star,color: Colors.amber,),
                         Text(clg.rating.toString())
                       ],
                     )
                   ],
                 ),
                    SizedBox(height: 10,),
                    Text(clg.name,style: TextStyle(fontSize: 20),),
                    SizedBox(height: 6,),
                    Text(clg.address,style: TextStyle(fontSize: 16),),
                    DefaultTabController(
                        length: 2, child:
                    Column(
                      children: [
                        TabBar(
                          indicatorColor: Colors.deepOrange.shade800,
                            unselectedLabelColor: Colors.grey,
                            labelColor: Colors.deepOrange,
                            tabs: [
                           Tab(text: "About",),
                              Tab(text: "Gallery",),
                        ]),
                      SizedBox(
          height: 540,child: TabBarView(
                        children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Establishment year",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 2,),
                            Text(clg.estab.toString(),style: TextStyle(fontSize: 15,color: Colors.deepOrange)),
                            SizedBox(height: 15,),
                            Text("Specialization",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 5,),
                            Text(clg.spclize,style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                            SizedBox(height: 15,),
                            Text("Accreditation",style: TextStyle(fontSize: 17),),
                            Text(clg.accredit,style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                            SizedBox(height: 15,),
                            Text("Affiliation",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 2,),
                            Text(clg.affiliated,style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                            SizedBox(height: 15,),
                            Text("Fee",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 2,),
                            Text("${clg.minFee} - ${clg.maxFee}",style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                            SizedBox(height: 15,),
                            Text("Annual Fee",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 2,),
                            Text(clg.annualfee.toString(),style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                            SizedBox(height: 15,),
                            Text("Courses Offered",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 2,),
                            Text(clg.courses,style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                            SizedBox(height: 15,),
                            Text("Duration",style: TextStyle(fontSize: 17),),
                            SizedBox(height: 2,),
                            Text(clg.duration,style: TextStyle(fontSize: 15,color: Colors.deepOrange),),
                          ]),
                    ) ,// Gallery Tab
                          images != null && images.isNotEmpty
                              ? GridView.builder(
                            padding: const EdgeInsets.all(10),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                            itemCount: images.length,
                            itemBuilder: (context, index) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  images[index],
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          )
                              : Center(
                            child: Text(
                              "No Gallery Images Available",
                              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                            ),
                          ),
                  ],
                ),
                    )
        ]
      ),
      )
      ]
            ),

    ),
        Padding(
          padding: const EdgeInsets.only(bottom: 30.0,left: 20.0,right: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green,
              foregroundColor: Colors.white),
                  onPressed: (){}, child: Text("Approve",style: TextStyle(fontSize: 15),)),
              ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange.shade800,
                  foregroundColor: Colors.white),
                  onPressed: (){}, child: Text("Reject",style: TextStyle(fontSize: 15),))
            ],
          ),
        )
    ]
    )
    )
    );
  }
}
