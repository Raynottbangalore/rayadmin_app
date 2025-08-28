import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynottadmin/screens/admin_home.dart';
import 'package:raynottadmin/screens/agent_home.dart';
import 'package:raynottadmin/screens/superhome.dart';

import '../helper/fire_helper.dart';

class AgentRegister extends StatefulWidget {
  @override
  _AgentRegisterState createState() => _AgentRegisterState();
}

class _AgentRegisterState extends State<AgentRegister> {
  String? email;
  String? branch;
  String? pass;
  GlobalKey<FormState> formkey = GlobalKey();
  bool confrmpass = true;
  bool showpass = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade500,
              Colors.blue.shade900,
              Colors.indigo.shade900,
              Colors.black,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Form(
          key: formkey,
          child: Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Text(
                    "Register",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,),
                  ),
                ),
                SizedBox(height: 35,),
                Container(
                  width: 300,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white70,
                  ),
                  child: Column(
                    children: [
                      // Username Field
                      TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          labelText: "Email",
                          hintText: "Enter Email",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        validator: (username) {
                          if (username == null || username.isEmpty) {
                            return "Enter valid email";
                          }
                          return null;
                        },
                        onSaved: (eemail) {
                          email = eemail;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.apartment),
                          labelText: "Branch",
                          hintText: "Enter Branch name",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        validator: (branch) {
                          if (branch == null || branch.isEmpty) {
                            return "Enter valid Branch name";
                          }
                          return null;
                        },
                        onSaved: (branchh) {
                          branch = branchh;
                        },
                      ),
                      SizedBox(height: 20,),
                      // Password Field
                      TextFormField(
                        obscureText: showpass,
                        obscuringCharacter: "*",
                        decoration: InputDecoration(
                          labelText: "Password",
                          hintText: "Enter password",
                          prefixIcon: Icon(Icons.lock),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                showpass = !showpass;
                              });
                            },
                            icon: Icon(
                              showpass
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        validator: (password) {
                          if (password == null || password.isEmpty) {
                            return "Enter valid password";
                          }
                          return null;
                        },
                        onSaved: (pwd) {
                          pass = pwd;
                        },
                      ),
                      SizedBox(height: 30),
                      // Register Button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo.withOpacity(0.3),
                          foregroundColor: Colors.white,
                          minimumSize: Size(200, 50),
                        ),
                        onPressed: () {
    if (formkey.currentState!.validate()) {
    formkey.currentState!.save();
    FirebaseHelper()
        .SignUp(
    emailid: email!,
    password: pass!,
    role: "Agent",
    )
        .then((value) {
    if (value == null) {
    Get.snackbar(
    "Success", "Account created successfully!");
    Navigator.push(context, MaterialPageRoute(
    builder: (context) => AgentHome()));
    }
    else {
    Get.snackbar("Error", value);
    }
    });
    }
    },child:  Text(
                        "Register",
                        style: TextStyle(fontSize: 16),


    ),
                      )
    ]
    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
