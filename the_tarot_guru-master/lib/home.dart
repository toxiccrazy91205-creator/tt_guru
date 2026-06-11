import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:the_tarot_guru/main_screens/Products/cart.dart';
import 'package:the_tarot_guru/main_screens/OshoZen.dart';
import 'package:the_tarot_guru/main_screens/Profile/profile.dart';
import 'package:the_tarot_guru/main_screens/RiderWaite.dart';
import 'package:the_tarot_guru/main_screens/other_screens/help_and_support.dart';
import 'package:the_tarot_guru/main_screens/products/products.dart';
import 'package:the_tarot_guru/main_screens/subscription/pre_subscribe.dart';
import 'package:the_tarot_guru/main_screens/subscription/subscribe.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_tarot_guru/l10n/app_localizations.dart';
import 'package:the_tarot_guru/main_screens/warnings/unsubscribe.dart';
import 'package:http/http.dart' as http;



class AppSelect extends StatefulWidget {
  const AppSelect({super.key});

  @override
  _AppSelectState createState() => _AppSelectState();
}

class _AppSelectState extends State<AppSelect> with SingleTickerProviderStateMixin {
  String firstName = '';
  String lastName = '';
  String createdAt = '';
  int SubscriptionStatus = 0;
  int freebyadmin = 0;
  int freewarning = 0;
  int trialperiod = 0;
  int accountStatus = 0;
  late int userId;
  late double TitleFontsSize = 23;
  late double SubTitleFontsSize = 18;
  late double ContentFontsSize = 16;
  late double ButtonFontsSize = 15;

  Timer? _timer;
  String remainingTime = '';

  @override
  void initState() {
    super.initState();
    _loadLocalData();
    _fetchUserDetails();
  }

  _loadLocalData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      firstName = prefs.getString('firstName') ?? '';
      lastName = prefs.getString('lastName') ?? '';
      userId = prefs.getInt('userid') ?? 0;
      TitleFontsSize = prefs.getDouble('TitleFontSize') ?? 23;
      SubTitleFontsSize = prefs.getDouble('SubtitleFontSize') ?? 18;
      ContentFontsSize = prefs.getDouble('ContentFontSize') ?? 16;
      ButtonFontsSize = prefs.getDouble('ButtonFontSize') ?? 18;
    });
  }

  _fetchUserDetails() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int userId = prefs.getInt('userid') ?? 0;

      var url = 'https://thetarotguru.com/tarotapi/userprofile.php';
      var response = await http.post(Uri.parse(url), body: {
        'user_id': userId.toString(),
      });
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);

        var userDetails = responseData['user_details'] ?? {};
        var subscriptionDetails = responseData['subscription_details'] ?? {};

        setState(() {
          SubscriptionStatus = int.tryParse(subscriptionDetails['subscription_status'] ?? '0') ?? 0;
          freebyadmin = int.tryParse(subscriptionDetails['free_by_admin'] ?? '0') ?? 0;
          freewarning = int.tryParse(subscriptionDetails['warning'] ?? '0') ?? 0;
          trialperiod = int.tryParse(subscriptionDetails['trial_warning']) ?? 0;
          accountStatus = int.tryParse(userDetails['account_status']) ?? 0;
          prefs.setInt('subscription_status', SubscriptionStatus);
          prefs.setInt('free_by_admin', freebyadmin);
          prefs.setInt('warning', freewarning);
          prefs.setInt('trial_warning', trialperiod);
          prefs.setInt('account_status', accountStatus);
          createdAt = userDetails['created_at'] ?? '';
          prefs.setString('created_at', createdAt);
        });



        if (isWithin48Hours()) {
          startCountdown();
        }
      } else {
        print('Failed to fetch user details. Status Code: ${response.statusCode}');
      }
    } catch (error) {
      print('Error fetching user details: $error');
    }
  }

  void startCountdown() {
    const oneSecond = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSecond,
          (Timer timer) {
        setState(() {
          remainingTime = calculateRemainingTime();
        });
      },
    );
  }

  String calculateRemainingTime() {
    if (createdAt.isEmpty) {
      return '00:00:00';
    }

    DateTime createdAtDateTime = DateTime.parse(createdAt);
    DateTime now = DateTime.now();
    Duration difference = now.difference(createdAtDateTime);

    int remainingHours = 48 - difference.inHours;
    int remainingMinutes = 59 - difference.inMinutes % 60;
    int remainingSeconds = 59 - difference.inSeconds % 60;

    return '$remainingHours:${remainingMinutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  bool isWithin48Hours() {
    if (createdAt.isEmpty) {
      return false;
    }

    DateTime createdAtDateTime = DateTime.parse(createdAt);
    Duration difference = DateTime.now().difference(createdAtDateTime);

    return difference.inHours < 48;
  }

  @override
  void dispose() {
    // Cancel the timer only if it has been initialized
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color.fromRGBO(19, 14, 42, 1),
                  const Color.fromRGBO(19, 14, 42, 1),
                  Colors.deepPurple.shade900.withValues(alpha: 0.9),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Image.asset(
              'assets/images/Screen_Backgrounds/bg1.png',
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(.3),
            ),
          ),
          Positioned(
            top: 5,
            left: 0,
            right: 0,
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Profile(),
                    ),
                  );
                }, icon: const Icon(
                  Icons.account_circle,
                  size: 30,
                  color: Colors.white,
                )),
                IconButton(onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartPage(),
                    ),
                  );
                }, icon: const Icon(
                  Icons.shopping_bag,
                  size: 30,
                  color: Colors.white,
                )),
                // Subscription icon removed
              ],
              title: Text(
                AppLocalizations.of(context)!.apptitle,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: SubTitleFontsSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AppBar().preferredSize.height*2,
                      ),
                      Text(
                        AppLocalizations.of(context)!.hello,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: SubTitleFontsSize,
                            fontWeight: FontWeight.w600
                        ),
                      ),
                      Text(
                        '$firstName $lastName',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: TitleFontsSize,
                            fontWeight: FontWeight.w600
                        ),
                      ),

                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  // Subscription warnings removed
                  const SizedBox(
                    height: 20,
                  ),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => OshoZenTarot()));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),

                              image: const DecorationImage(
                                image: AssetImage('assets/images/other/LogoBg.png'),
                                fit: BoxFit.cover,
                                opacity: 0.5,
                              ),
                              border: Border.all(
                                  width: 2,
                                  color: const Color(0xFF906BFF)
                              )
                          ),
                          width: double.infinity,
                          height: 150,
                          child: Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.fromLTRB(25, 0, 25, 0),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.grey.withValues(alpha: 0.1),
                                ),
                                height: 100,
                                width: 100,
                                child: Image.asset('assets/images/cards/osho.jpg',width: 50,height: 50,),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.4,
                                child: Text(AppLocalizations.of(context)!.oshotitle,style: TextStyle(color: Colors.white,fontSize: ButtonFontsSize,fontWeight: FontWeight.w800),),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => RiderWaiteTarot()));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              gradient: LinearGradient(
                                  colors: [
                                    Colors.grey.withValues(alpha: 0.4),
                                    Colors.grey.withValues(alpha: 0.4)
                                  ]
                              ),
                              border: Border.all(
                                  width: 2,
                                  color: const Color(0xFF906BFF)
                              )
                          ),
                          width: double.infinity,
                          height: 150,
                          child: Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.fromLTRB(25, 0, 25, 0),
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.grey.withValues(alpha: 0.1),

                                ),
                                height: 100,
                                width: 100,
                                child: Image.asset('assets/images/cards/rider.jpg',width: 75,height: 75,),
                              ),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width *0.9-200,
                                child: Text(AppLocalizations.of(context)!.ridertitle,style: TextStyle(color: Colors.white,fontSize: ButtonFontsSize,fontWeight: FontWeight.w800),),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Products()));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              gradient: LinearGradient(
                                  colors: [
                                    Colors.grey.withValues(alpha: 0.4),
                                    Colors.grey.withValues(alpha: 0.4)
                                  ]
                              ),
                              image: const DecorationImage(
                                image: AssetImage('assets/images/other/LogoBg.png'),
                                fit: BoxFit.cover,
                                opacity: 0.5,
                              ),
                              border: Border.all(
                                  width: 2,
                                  color: const Color(0xFF906BFF)
                              )
                          ),
                          width: double.infinity,
                          height: 150,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(AppLocalizations.of(context)!.producttitle,style: TextStyle(color: Colors.white,fontSize: ButtonFontsSize,fontWeight: FontWeight.w800),)
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                    ],
                  )
                ],
              )
            ),
          ),
        ),
        ],
      ),
    );
  }
}

class $ {
}
