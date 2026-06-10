import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_tarot_guru/home.dart';
import 'package:the_tarot_guru/intro.dart';
import 'package:the_tarot_guru/main_screens/Register/otp_verify.dart';
import 'package:the_tarot_guru/main_screens/controller/api_helper.dart';


class LoginController {
  TextEditingController Username = TextEditingController();
  TextEditingController password = TextEditingController();

  String LOGINKEY = "isLogin";
  bool? isLogin = false;

  void UserLogin(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (Username.text != "" || password.text != "") {
      try {
        String uri = "${ApiHelper.baseUrl}/auth/login";
        var requestBody = jsonEncode({
          "username": Username.text,
          "password": password.text,
        });
        var res = await http.post(
          Uri.parse(uri), 
          headers: {"Content-Type": "application/json"},
          body: requestBody
        );
        print("Raw API Response: ${res.body}");
        
        var response = jsonDecode(res.body);
        
        // FastAPI returns 401 for incorrect credentials
        if (res.statusCode == 200) {
          // Token successfully received
          String token = response['access_token'];
          prefs.setBool(LOGINKEY, true);
          prefs.setString('jwt_token', token); // Securely store JWT token
          
          // Note: In a full refactoring, we'd fetch user details from an authenticated /me endpoint here.
          // For now, if the API was updated to return user details alongside the token, you can extract them:
          if (response.containsKey('firstName')) {
             prefs.setString('firstName', response['firstName']);
             prefs.setString('lastName', response['lastName']);
             prefs.setString('email', response['email']);
             prefs.setInt('phone', int.parse(response['phone'].toString()));
             prefs.setInt('userid', int.parse(response['userid'].toString()));
             prefs.setInt('subscription_status', int.parse(response['subscription_status'].toString()));
             prefs.setInt('free_by_admin', int.parse(response['free_by_admin'].toString()));
             prefs.setInt('warning', int.parse(response['warning'].toString()));
             prefs.setInt('trial_warning', int.parse(response['trial_warning'].toString()));
          }

          Fluttertoast.showToast(
            msg: "Login Success",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 15,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            fontSize: 16.0,
          );
          NavigateToHome(context, response['lang'] ?? 'en');
        } else if (response['detail'] != null) {
          // FastAPI standard error format
          Fluttertoast.showToast(
            msg: response["detail"],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 15,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        } else {
          Fluttertoast.showToast(
            msg: response["message"],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 15,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        }
      } catch (e) {
        print("Login Error: $e");
        Fluttertoast.showToast(
          msg: "Error: $e",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 15,
          backgroundColor: Colors.black,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } else {
      Fluttertoast.showToast(
        msg: "fill all the fields",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 15,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  void NavigateToHome(BuildContext context,String language) async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AppSelect()),
    );
  }

  void NavigateToIntro(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SplashView()),
    );
  }

  void logout(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clears all data from SharedPreferences
    NavigateToIntro(context);
  }

}
