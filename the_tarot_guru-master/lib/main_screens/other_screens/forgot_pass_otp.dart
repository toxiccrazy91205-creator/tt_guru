import 'package:flutter/material.dart';
import 'package:the_tarot_guru/l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:the_tarot_guru/main_screens/other_screens/new_pass.dart';

class ForgotPasswordOTPVerify extends StatefulWidget {
  final String email;
  final int otp;

  const ForgotPasswordOTPVerify({super.key, 
    required this.email,
    required this.otp,
  });
  @override
  _ForgotPasswordOTPVerifyState createState() => _ForgotPasswordOTPVerifyState();
}

class _ForgotPasswordOTPVerifyState extends State<ForgotPasswordOTPVerify> {

  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final TextEditingController _controller3 = TextEditingController();
  final TextEditingController _controller4 = TextEditingController();
  bool otpflag = false;

  late FocusNode _focusNode1;
  late FocusNode _focusNode2;
  late FocusNode _focusNode3;
  late FocusNode _focusNode4;

  @override
  void initState() {
    super.initState();
    print(widget.otp);
    _focusNode1 = FocusNode();
    _focusNode2 = FocusNode();
    _focusNode3 = FocusNode();
    _focusNode4 = FocusNode();
  }

  void _onContinuePress() async {
    String pin = _controller1.text + _controller2.text + _controller3.text + _controller4.text;

    int otpFromResponse = widget.otp; // Get the OTP from the response object
    String otpFromResponseString = otpFromResponse.toString(); // Convert it to a string
    if (pin == otpFromResponseString) { // Compare the entered OTP with the OTP from the response
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SetNewPasswordScreen(email: widget.email)),
      );
    } else {
      Fluttertoast.showToast(
        msg: "Incorrect OTP",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 15,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      setState(() {
        otpflag = true;
        pin = '';
      });
    }

  }


  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    _controller4.dispose();
    _focusNode1.dispose();
    _focusNode2.dispose();
    _focusNode3.dispose();
    _focusNode4.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xfff7f6fb),
      body: SafeArea(
          child: Container(
            color: const Color.fromRGBO(4, 2, 12, 1.0),
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/Screen_Backgrounds/bg1.png'),
                  fit: BoxFit.cover,
                  opacity: 0.1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 32,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 18,
                    ),
                    Container(
                      width: 200,
                      height: 200,
                      decoration: const BoxDecoration(
                        // color: Colors.deepPurple.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/images/intro/logo.png',
                      ),
                      // child: Text('logo',style: TextStyle(fontSize: 20),),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Text(
                      AppLocalizations.of(context)!.otpscreenlabel,
                      style: const TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      AppLocalizations.of(context)!.otpscreensubtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 28,
                    ),
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: _textFieldOTP(first: true, last: false, controller: _controller1, focusNode: _focusNode1)),
                              const SizedBox(width: 10), // Add space between boxes
                              Expanded(child: _textFieldOTP(first: false, last: false, controller: _controller2, focusNode: _focusNode2)),
                              const SizedBox(width: 10), // Add space between boxes
                              Expanded(child: _textFieldOTP(first: false, last: false, controller: _controller3, focusNode: _focusNode3)),
                              const SizedBox(width: 10), // Add space between boxes
                              Expanded(child: _textFieldOTP(first: false, last: true, controller: _controller4, focusNode: _focusNode4)),
                            ],
                          ),

                          const SizedBox(
                            height: 22,
                          ),
                          otpflag == true ? const Text('Wrong OTP', style: TextStyle(color: Colors.red,fontSize: 16),) : const SizedBox( height: 1,),
                          const SizedBox(height: 20,),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _onContinuePress,
                              style: ButtonStyle(
                                foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
                                backgroundColor: WidgetStateProperty.all<Color>(Colors.purple),
                                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14.0),
                                child: Text(
                                  AppLocalizations.of(context)!.verifylabel,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
      ),
    );
  }
  Widget _textFieldOTP({bool first = false, bool last = false, required TextEditingController controller, required FocusNode focusNode}) {
    return SizedBox(
      height: 85,
      width: 85,
      child: AspectRatio(
        aspectRatio: 1.0,
        child: TextField(
          autofocus: first, // Autofocus on the first field
          controller: controller,
          focusNode: focusNode, // Pass the focus node
          onChanged: (value) {
            if (value.isNotEmpty && !last) {
              // If the current field is not the last one and becomes non-empty, move focus to the next field
              FocusScope.of(context).nextFocus();
            } else if (value.isEmpty && !first) {
              // If the current field is not the first one and becomes empty, move focus to the previous field
              FocusScope.of(context).previousFocus();
            }
          },
          showCursor: false,
          readOnly: false,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          keyboardType: TextInputType.number,
          maxLength: 1,
          decoration: InputDecoration(
            counter: const Offstage(),
            enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(width: 2, color: Colors.black12),
                borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(width: 2, color: Colors.purple),
                borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
    );
  }

}

