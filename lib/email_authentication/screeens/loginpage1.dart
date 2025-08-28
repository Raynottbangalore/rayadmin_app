import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:raynottadmin/email_authentication/screeens/registerpage.dart';
import 'package:raynottadmin/screens/admin_home.dart';
import 'package:raynottadmin/screens/agent_home.dart';
import 'package:raynottadmin/screens/navhome.dart';
import '../helper/fire_helper.dart';


class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  String? mail;
  String? pwd;
  String? selectedRole; // New variable for role
  bool isPassVisible = false;
  GlobalKey<FormState> formkey = GlobalKey();

  final List<String> roles = ["Admin", "Agent","Super Admin"]; // Dropdown list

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
            child: Center(
              child: SingleChildScrollView( // Added for small screens
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    width: 350,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    child: Form(
                      key: formkey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.indigo.withOpacity(0.2),
                            child: Icon(Icons.school, size: 50, color: Colors.black),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Raynott",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 33,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            "Find the best schools for your child",
                            style: TextStyle(
                                fontSize: 15, color: Colors.white.withOpacity(0.6)),
                          ),
                          const SizedBox(height: 20),

                          // Email Field
                          TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              prefixIcon: Icon(Icons.person),
                              hintText: "Email",
                            ),
                            validator: (username) {
                              if (username == null ||
                                  username.isEmpty ||
                                  !username.contains("@") ||
                                  !username.contains(".com")) {
                                return "Enter a valid email";
                              }
                              return null;
                            },
                            onSaved: (eemail) {
                              mail = eemail;
                            },
                          ),
                          const SizedBox(height: 20),

                          // Password Field
                          TextFormField(
                            obscureText: !isPassVisible,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              prefixIcon: Icon(Icons.lock),
                              hintText: "Password",
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isPassVisible = !isPassVisible;
                                  });
                                },
                                icon: Icon(isPassVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                              ),
                            ),
                            validator: (password) {
                              if (password == null || password.isEmpty) {
                                return "Enter a valid password";
                              }
                              return null;
                            },
                            onSaved: (pass) {
                              pwd = pass;
                            },
                          ),
                          const SizedBox(height: 25),

                          // Login Button
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigo.withOpacity(0.4),
                              foregroundColor: Colors.white,
                              minimumSize: const Size(200, 50),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            onPressed: () async {
                              if (formkey.currentState?.validate() ?? false) {
                                formkey.currentState?.save();
                                FirebaseHelper()
                                    .signIn(email: mail!.trim(), password: pwd!.trim(), context: context)
                                    .then((credential)async{
                                  if(credential!= null && credential.user !=null){
                                    final snapshot = await FirebaseHelper()
                                        .firestore
                                        .collection("users")
                                        .doc(credential.user!.uid)
                                        .get();
                                    if (!snapshot.exists) {
                                      Get.snackbar("Error", "User data not found");
                                      return;
                                    }

                                    String role = snapshot["role"];
                                    if (role == "Admin") {
                                      Get.off(() => AdminHome()); // 👈 create this page
                                    } else if (role == "Super Admin") {
                                       Get.off(() => Navhome()); // 👈 create this page
                                    } else if(role == "Agent"){
                                      Get.off(() => AgentHome()); // fallback
                                    }
                                  } else {
                                    Get.snackbar("Login Failed",
                                        "Invalid email or password");
                                  }

                                });
                              }
                            },
                            child:
                            const Text("Login", style: TextStyle(fontSize: 16)),
                          ),
                          const SizedBox(height: 35),

                          // Signup Link
                          TextButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Registration()));
                            },
                            child: const Text(
                                "Don't have an account?  Sign Up"),
                          ),
                        ],
                      ),
                    ),
                  )
              ),
            )

        )
    );
  }
}

Future <void> showSAvePasswordDialog(BuildContext context,String email,String password)async{

  await showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          title:  Text("Save Password"),
          content: Text("Do you want to save your password?"),
          actions: [
            TextButton(
                onPressed: (){
                  Navigator.pop(context);
                }, child: Text("No")),
            TextButton(
                onPressed: ()async{
                  final storage = FlutterSecureStorage();
                  await storage.write(key: "email", value: email);
                  await storage.write(key: "password", value: password);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Password Saved Successfully"))
                  );
                }, child: Text("Yes"))
          ],
        );
      });
}
