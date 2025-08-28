import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FirebaseHelper {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  User? get user => auth.currentUser;

  Future<String?> SignUp(
      {required String emailid, required String password, required String role,}) async {
    try {
      final credential = await auth.createUserWithEmailAndPassword(
        email: emailid,
        password: password,
      );
      await firestore.collection("users").doc(credential.user!.uid).set({
        "uid": credential.user!.uid,
        "email": emailid,
        "role": role,
        "createdAt": FieldValue.serverTimestamp()
      });
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') return 'The password provided is too weak.';
      if (e.code == 'email-already-in-use') return 'The account already exists for that email.';
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  Future <UserCredential?> signIn(
      {required String email, required String password,required BuildContext context}) async {
    try {
      final credential = await auth.signInWithEmailAndPassword(
          email: email,
          password: password
      );
      if (credential.user != null) {
        await showSAvePasswordDialog(context, email, password);
      }
      return credential;
    } on FirebaseAuthException catch (e) {
      String msg = '';
      if (e.code == 'user-not-found') {
        msg = 'No user found for that email.';
      } else if (e.code == 'wrong-password')
        msg = 'Wrong password provided for that user.';
      else
        msg = e.message ?? 'Login failed';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      return null;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())));
      return null;
    }
  }
  Future<void> logout() async {
    await auth.signOut();
  }
}


Future<void> showSAvePasswordDialog(BuildContext context,String email,String password)async{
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