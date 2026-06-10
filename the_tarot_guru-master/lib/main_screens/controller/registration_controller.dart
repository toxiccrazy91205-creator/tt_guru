import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:the_tarot_guru/main_screens/Register/otp_verify.dart';
import 'package:the_tarot_guru/main_screens/Register/register.dart';
import 'package:the_tarot_guru/main_screens/controller/api_helper.dart';

class RegistrationController {
  TextEditingController first_name = TextEditingController();
  TextEditingController last_name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone_number = TextEditingController();
  TextEditingController country_code = TextEditingController();
  TextEditingController country = TextEditingController();
  TextEditingController gender = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm_password = TextEditingController();
  TextEditingController dobController = TextEditingController();

  DateTime? _dob;
  DateTime? get dob => _dob;

  void setDob(DateTime? dob) {
    _dob = dob;
  }

  Future<void> registerFunction(BuildContext context) async {
    final String dobString = dobController.text.isNotEmpty ? dobController.text : '';
    if (first_name.text.isNotEmpty &&
        last_name.text.isNotEmpty &&
        email.text.isNotEmpty &&
        phone_number.text.isNotEmpty &&
        dobString.isNotEmpty &&
        gender.text.isNotEmpty &&
        password.text.isNotEmpty &&
        confirm_password.text.isNotEmpty) {
      try {
        final String uri = "${ApiHelper.baseUrl}/auth/register";
        final Map<String, dynamic> requestBody = {
          "username": email.text, // Using email as username if no explicit username field
          "firstName": first_name.text,
          "lastName": last_name.text,
          "email": email.text,
          "phone": phone_number.text,
          "password": password.text,
        };
        
        final http.Response res = await http.post(
          Uri.parse(uri),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(requestBody)
        );

        print('Response is : ${res.body}');
        
        // HTTP 201 Created is the success code from FastAPI
        if (res.statusCode == 201) {
          final dynamic response = jsonDecode(res.body);
          
          // Note: OTP verification logic may need to be adapted if the new backend doesn't support it yet.
          // For now we simulate the previous success behavior:
          Map<String, dynamic> successResponse = {
            "status": "success",
            "message": "Registration successful",
            "email": email.text,
            ...response
          };
          
          _navigateToOTPVerifyPage(successResponse, context);
          Fluttertoast.showToast(
            msg: "Registration successful!",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 15,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        } else {
          final dynamic response = jsonDecode(res.body);
          Fluttertoast.showToast(
            msg: response["detail"] ?? "Registration failed",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 15,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RegisterNew()),
          );
        }
      } catch (e) {
        Fluttertoast.showToast(
          msg: "Try again after some time",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 15,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } else {
      Fluttertoast.showToast(
        msg: "Please Fill all details.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 15,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  void _navigateToOTPVerifyPage(Map<String, dynamic> response, BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OTPVerifyPageState(response)),
    );
  }
}
