import 'package:flutter/material.dart';
import 'package:raynottadmin/dummydata/colleges.dart';
import 'package:raynottadmin/screens/reg_instdetails.dart';

class RegInst extends StatefulWidget {
  final List<Colleges> colleges;   // accept list
  const RegInst({super.key, required this.colleges});
  @override
  State<RegInst> createState() => _RegInstState();
}

class _RegInstState extends State<RegInst> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.pop(context)),
        title: const Text(
          "Registered Institutions",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black, // makes text & back arrow black
      ),
      body: ListView.separated(
          padding: const EdgeInsets.all(8),
          itemCount: collegelist.length,
          separatorBuilder: (context, index) =>
          const Divider(
            height: 1,
            thickness: 0.6,
            indent: 70, // starts divider after avatar
            endIndent: 15,
          ),
                  itemBuilder: (context,index){
                    final clg = collegelist[index];
                    return ListTile(
                        leading: CircleAvatar(backgroundImage: AssetImage(clg.image),radius: 25,),
                        title: Text(clg.name,style: TextStyle(color: Colors.black),),
                        subtitle: Text(clg.place,maxLines: 2,),
                        trailing: ElevatedButton(style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 1,horizontal: 15)
                        ),
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> RegInstdetails(colleges: clg)));
                            }, child: Text("View details",style: TextStyle(fontSize: 12),))
                    );
                  }),
    );
  }
}
