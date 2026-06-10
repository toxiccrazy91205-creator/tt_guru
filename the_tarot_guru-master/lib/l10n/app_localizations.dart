import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('gu'),
    Locale('hi')
  ];

  /// Use everywhere inside app for title
  ///
  /// In en, this message translates to:
  /// **'The Tarot Guru'**
  String get apptitle;

  /// Welcome text message
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// Welcome text message
  ///
  /// In en, this message translates to:
  /// **'Welcome To,'**
  String get welcome;

  /// Title use every where in app for Osho Zen Tarot
  ///
  /// In en, this message translates to:
  /// **'Osho Zen'**
  String get oshotitle;

  /// Title use every where in app for Rider Waite
  ///
  /// In en, this message translates to:
  /// **'Rider Waite'**
  String get ridertitle;

  /// Title use every where in app for Products
  ///
  /// In en, this message translates to:
  /// **'Our Products'**
  String get producttitle;

  /// Use as full title in whole app
  ///
  /// In en, this message translates to:
  /// **'Osho Zen Tarot'**
  String get oshofulltitle;

  /// Use as full title in whole app
  ///
  /// In en, this message translates to:
  /// **'Rider Waite Tarot'**
  String get riderfulltitle;

  /// No description provided for @newspreadd.
  ///
  /// In en, this message translates to:
  /// **'New Spread'**
  String get newspreadd;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Deck'**
  String get decktitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Save Spread'**
  String get savespread;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'About Osho Zen Tarot'**
  String get aboutoshozen;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'About Rider Waite Tarot'**
  String get aboutriderwaite;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get thankyou;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Sorry!'**
  String get sorry;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Payment done Successfully'**
  String get paymentsuccesstitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Payment Failed'**
  String get paymentfailtitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'You can now enjoy full app access for lifetime. T&C apply. Happy Tarot'**
  String get paymentsuccesssubmessage;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Back To App'**
  String get backtoapp;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Back To Home'**
  String get backtohome;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Get Unlimited \nExclusive Access'**
  String get subscriptionmaintitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'And get lifetime access'**
  String get sucscriptionsubtitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'All spread access'**
  String get subsctiptionpointone;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Lifetime access'**
  String get subsctiptionpointtwo;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Ads free app'**
  String get subsctiptionpointthree;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Subscribe Now'**
  String get subscribenow;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'You have our \nExclusive Access'**
  String get presubscribemaintitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Spread Details'**
  String get spreaddetails;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Card Category'**
  String get cardcategory;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptioninspread;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'New Spread'**
  String get newspreadtitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Tarot'**
  String get tarotsubtitle;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get reversedinspread;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Niscurse'**
  String get niscureinspread;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Vivran'**
  String get vivraninspread;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Parinam'**
  String get parinaminspread;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Vishesta'**
  String get vishestainspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Single Card'**
  String get singlecard;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Three Card'**
  String get threecard;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Diamond'**
  String get thediamond;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Flying Bird'**
  String get theflyingbird;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Key'**
  String get thekey;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Paradox'**
  String get theparadox;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Mirror'**
  String get themirror;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Celtic Cross'**
  String get celticcross;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get relationship;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Unification'**
  String get unification;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Two Card Spread'**
  String get twocard;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Four Card Spread'**
  String get fourcardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Five Card Spread'**
  String get fivecardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Money Spread'**
  String get moneyspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Six Card Spread'**
  String get sixcardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Seven Card Spread'**
  String get sevencardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Horseshoe Spread'**
  String get thehorseshoespread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Eight Card Spread'**
  String get eightcardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Nine Card Spread'**
  String get ninecardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Twelve Card Spread'**
  String get twelvecardspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'Circular Spread'**
  String get circularspread;

  /// This is button label
  ///
  /// In en, this message translates to:
  /// **'The Alchemist'**
  String get theelcemist;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Save Spread'**
  String get spreadsave;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Enter a name for the spread'**
  String get spreadtextinputname;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Display for selecting single card spread
  ///
  /// In en, this message translates to:
  /// **'Newbie Tarot readers start with a card for initial Yes, No questions. The questioner has to draw one card from the Major Arcana cards. That card shows the environment around the question. The symbol of the card indicates the internal problems of the questioner\'s situation. It tells how the questioner\'s day or week will be. This method teaches the reader how to understand and solve problems of daily life.'**
  String get riderSingleCardText;

  /// Display for selecting two card spread
  ///
  /// In en, this message translates to:
  /// **'As confidence increases, the reader should move forward. Instead of just asking one or two small questions, keep using only the cards of the Major Arcana. First concentrate on the question asked by the questioner. Draw a card from the Major Arcana yourself and explain its meaning. Later, understand its meaning by drawing another card to solve it and find its solution.'**
  String get riderTwoCardText;

  /// Display for selecting three card spread
  ///
  /// In en, this message translates to:
  /// **'The three card spread shows the situation in question in the past, present and future. The first card shows the impact of the past on the current situation. The second card draws attention to the problem at hand. The third card shows future possibilities. This spread becomes very useful especially for beginners. Use only Major Arcana cards in that also'**
  String get riderThreeCardText;

  /// Display for selecting four card spread
  ///
  /// In en, this message translates to:
  /// **'This is the final spread to use only the Major Arcana. Draw four cards and arrange them as shown in the spread'**
  String get riderFourCardSpreadText;

  /// Display for selecting five card spread
  ///
  /// In en, this message translates to:
  /// **'Five Card Spread'**
  String get riderFiveCardSpreadText;

  /// Display for selecting money spread
  ///
  /// In en, this message translates to:
  /// **'Money Spread'**
  String get riderMoneySpreadText;

  /// Display for selecting six card spread
  ///
  /// In en, this message translates to:
  /// **'Six Card Spread'**
  String get riderSixCardSpreadText;

  /// Display for selecting seven card spread
  ///
  /// In en, this message translates to:
  /// **'Seven Card Spread'**
  String get riderSevenCardSpreadText;

  /// Display for selecting the horseshoe spread
  ///
  /// In en, this message translates to:
  /// **'The Horseshoe Spread'**
  String get riderTheHorseshoeSpreadText;

  /// Display for selecting eight card spread
  ///
  /// In en, this message translates to:
  /// **'Eight Card Spread'**
  String get riderEightCardSpreadText;

  /// Display for selecting nine card spread
  ///
  /// In en, this message translates to:
  /// **'Nine Card Spread'**
  String get riderNineCardSpreadText;

  /// Display for selecting celtic cross spread
  ///
  /// In en, this message translates to:
  /// **'Celtic Cross'**
  String get riderCelticCrossSpreadText;

  /// Display for selecting twelve card spread
  ///
  /// In en, this message translates to:
  /// **'Twelve card spread_controller'**
  String get riderTwelveCardSpreadText;

  /// Display for selecting circular spread
  ///
  /// In en, this message translates to:
  /// **'Circular Spread'**
  String get riderCircularSpreadText;

  /// Display for selecting the elcemist spread
  ///
  /// In en, this message translates to:
  /// **'The Elcemist'**
  String get riderTheElcemistText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'A single card - for insight into any situation, or as your meditation for the day.'**
  String get oshoSingleCardText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'In this spread you should decide which is stand for. For instance: Past Present and Future or Love, Health and Career and so on.'**
  String get oshoThreeCardText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'This layout is useful for more clarity on a specific issue.'**
  String get oshoTheDiamondText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'This layout is designed into the shape of a bird taking flight. The cards chosen and placed in the left wind feminine, receptive energies in the moment, while the right wing symbolizes our male active energies. The First card picked is the initiator of the flight, hence stems for the masculine side. Each succeeding card responds to the previous one ad lifts the \'bird\' higher, allowing the questioner to move into greater clarity and inner spaciousness.'**
  String get oshoTheFlyingBirdText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'The key layout can \'open the door\' to insight regarding hidden, unconscious aspects of a particular issue. Also, it may be used as a general reading for a here/now insight into your inte-riority.'**
  String get oshoTheKeyText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Shuffle the deck of cards for a few minutes. Split the deck into three packs and select one. The top card of the stack you have chosen represents the here/now. The bottom card represents the past-life influences. Fan the rest of this stack and select ome more card. This card represents the insight into the paradox.'**
  String get oshoTheParadoxText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'This spread is used to gain insight when relating with another (beloved, friend, relative, etc.). It shows each individual in his/her current life process as well as the composite energies or partnership. Left cards(1,2,3) - Your in the here/now. 7-9 cards - Outer manifestation of the partnership. 10-12 cards - inner spiritual purpose.'**
  String get oshoTheMirrorText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'This traditional layout is used for clarity om a specific issue as well as for general readings. In the Osho Zen Tarot, the positions of the cards have slightly different meanings.'**
  String get oshoCelticCrossText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'This spread offers a quick look at your relating with the other, whether \'the other\' is your boss, lover, friend, sister, parent, etc.'**
  String get oshoRelationshipText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'This spread can be used in any situation involving two people. Cards in middle is common relations between partners, opposite cards represent internal state of each partner.'**
  String get oshoUnificationText;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewdetails;

  /// Use as button title
  ///
  /// In en, this message translates to:
  /// **'Reveal card'**
  String get revealcard;

  /// button use in check out
  ///
  /// In en, this message translates to:
  /// **'Buy now'**
  String get buynow;

  /// Message prompting users to fill their details for registration
  ///
  /// In en, this message translates to:
  /// **'Fill your details and enjoy the new world of Tarot.'**
  String get registermessage;

  /// Button label for registering an account
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get registernowlabel;

  /// Label for input field asking for the user's first name
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstnamelabel;

  /// Label for input field asking for the user's last name
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastnamelabel;

  /// Label for input field asking for the user's email address
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get emaillabel;

  /// Label for input field asking for the user's phone number
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phonenumberlabel;

  /// Label for selecting gender as male
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get malelabel;

  /// Label for selecting gender as female
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get femallabel;

  /// Label for selecting gender as other
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherlabel;

  /// Label for input field asking for the user's password
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordlabel;

  /// Label for input field asking the user to confirm their password
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmpassword;

  /// Button label for signing in to the app
  ///
  /// In en, this message translates to:
  /// **'Login in'**
  String get singin;

  /// Text indicating the option to continue with a different action
  ///
  /// In en, this message translates to:
  /// **'Or Continue with'**
  String get orcontinuewith;

  /// Question asking if the user doesn't have an account
  ///
  /// In en, this message translates to:
  /// **'Don’t have account?'**
  String get donthaveaccountlabel;

  /// Label for the sign-in action
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get singinlabel;

  /// Label for input field asking the user to enter their PIN
  ///
  /// In en, this message translates to:
  /// **'Enter Your Pin'**
  String get pinentrylabel;

  /// Subtitle indicating the purpose of setting a PIN for the app
  ///
  /// In en, this message translates to:
  /// **'Set Pin For Open App'**
  String get pinscreensubtitle;

  /// Label for input field asking the user to enter the OTP
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get otpscreenlabel;

  /// Subtitle indicating the purpose of verifying the OTP
  ///
  /// In en, this message translates to:
  /// **'Verify your otp'**
  String get otpscreensubtitle;

  /// Button label for verifying an action
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifylabel;

  /// Label for the user's profile section
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profilelabel;

  /// Label for the section displaying user details
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userdetails;

  /// Label for the user's address
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addresslabel;

  /// Label for the section displaying user orders
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orderslabel;

  /// Label for the app's settings section
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settinglabel;

  /// Label for the section displaying subscription details
  ///
  /// In en, this message translates to:
  /// **'Subscription Details'**
  String get subscriptionlabel;

  /// Label for the section displaying books
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get bookslabel;

  /// Label for displaying the price of items
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pricelabel;

  /// use as label for settings
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get languageslabel;

  /// Use as label for logout button
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutlabel;

  /// Select Language label
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectlangauge;

  /// Add Address label for title
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addaddress;

  /// Billing Name label
  ///
  /// In en, this message translates to:
  /// **'Billing Name'**
  String get billingname;

  /// Use as placeholder
  ///
  /// In en, this message translates to:
  /// **'Please enter billing name'**
  String get bilingnameplaceholder;

  /// Address Line 1 label
  ///
  /// In en, this message translates to:
  /// **'Address Line 1'**
  String get addressline1;

  /// Please enter address line 1
  ///
  /// In en, this message translates to:
  /// **'Please enter address line 1'**
  String get addressline1placeholder;

  /// Address Line 2 label
  ///
  /// In en, this message translates to:
  /// **'Address Line 2'**
  String get addressline2;

  /// Please enter address line 2
  ///
  /// In en, this message translates to:
  /// **'Please enter address line 2'**
  String get addressline2laceholder;

  /// Postal Code
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get postalcode;

  /// Please enter postal code
  ///
  /// In en, this message translates to:
  /// **'Please enter postal code'**
  String get postalcodelaceholder;

  /// City
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get citylabel;

  /// Please enter city
  ///
  /// In en, this message translates to:
  /// **'Please enter city'**
  String get citylabellaceholder;

  /// State
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get statelabel;

  /// Please enter State
  ///
  /// In en, this message translates to:
  /// **'Please enter State'**
  String get stateplaceholder;

  /// Country
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countrylabel;

  /// Please enter country
  ///
  /// In en, this message translates to:
  /// **'Please enter country'**
  String get cuntryplaceholder;

  /// Submit button
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitbuttonlabel;

  /// Continue with email for sign in App
  ///
  /// In en, this message translates to:
  /// **'Continue with email for sign in App'**
  String get loginsubtitle;

  /// Login
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get logintitle;

  /// Enter your gmail address
  ///
  /// In en, this message translates to:
  /// **'Enter your gmail address'**
  String get loginemaillabel;

  /// Enter your password
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginpasswordlabel;

  /// Sign in
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get signintextlabel;

  /// Register button
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get signup;

  /// Verify your secret pin
  ///
  /// In en, this message translates to:
  /// **'Verify your secret pin'**
  String get loginpinsubtitle;

  /// Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Major Arcana
  ///
  /// In en, this message translates to:
  /// **'Major Arcana'**
  String get oshomajorarcana;

  /// Fire
  ///
  /// In en, this message translates to:
  /// **'Fire'**
  String get oshofire;

  /// Water
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get oshowater;

  /// Earth
  ///
  /// In en, this message translates to:
  /// **'Earth'**
  String get oshoearth;

  /// Clouds
  ///
  /// In en, this message translates to:
  /// **'Clouds'**
  String get oshoclouds;

  /// Major Arcana
  ///
  /// In en, this message translates to:
  /// **'Major Arcana'**
  String get ridermajorarcana;

  /// Pentacles
  ///
  /// In en, this message translates to:
  /// **'Pentacles'**
  String get riderpentacles;

  /// Cups
  ///
  /// In en, this message translates to:
  /// **'Cups'**
  String get ridercups;

  /// Swords
  ///
  /// In en, this message translates to:
  /// **'Swords'**
  String get riderswords;

  /// Wands
  ///
  /// In en, this message translates to:
  /// **'Wands'**
  String get riderwands;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please enter First Name'**
  String get regiurefirstname;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please enter Last Name'**
  String get regiurelastname;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please enter Email'**
  String get regiureemail;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please select Gender'**
  String get regiuregender;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please enter Date of Birth'**
  String get regiuredob;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please enter Password'**
  String get regiurepassword;

  /// Error label for empty field
  ///
  /// In en, this message translates to:
  /// **'Please confirm Password'**
  String get regiureconfirmpassword;

  /// Tagline of the application
  ///
  /// In en, this message translates to:
  /// **'Know your past, recognize your present and create your future. Know the answer to every question of your life through Tarot cards.'**
  String get punchline;

  /// Help and Support button label
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpandsupportlabel;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Help and Support page for our Tarot Card Reading app. Here, you can find essential information about using the app, managing your account, handling subscriptions, and understanding our non-refundable policy.'**
  String get helpandsupportintro;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get helpandsupportsubscriptionlabel;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Subscribing'**
  String get helpandsupportsubscriptiontext1label;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'To subscribe to our premium service, visit the subscription section in the app and select your preferred plan.'**
  String get helpandsupportsubscriptiontext1;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Managing Subscriptions'**
  String get helpandsupportsubscriptiontext2label;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'You can not manage or cancel your subscription.'**
  String get helpandsupportsubscriptiontext2;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Non-Refundable Policy'**
  String get helpandsupportprivacylabel;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Payment and Billing'**
  String get helpandsupportprivacytext1label;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'We accept all type of online payment including credit cards and payment methods supported by your device’s app store. For all type of payment problems mail us at : support@thetarotguru.com'**
  String get helpandsupportprivacytext1;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Privacy and Security'**
  String get helpandsupportprivacytext2label;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'We are committed to protecting your privacy. For detailed information on how we use and protect your data, please read our full Privacy Policy.'**
  String get helpandsupportprivacytext2;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get helpandsupportcontactuslabel;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Email: '**
  String get helpandsupportcontactustext1label;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'support@thetarotguru.com'**
  String get helpandsupportcontactustext1;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Phone: '**
  String get helpandsupportcontactustext2label;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'+91 98250 38362'**
  String get helpandsupportcontactustext2;

  /// Help and Support text
  ///
  /// In en, this message translates to:
  /// **'Select Font Size'**
  String get selectfontsizelabel;

  /// Special Prediction
  ///
  /// In en, this message translates to:
  /// **'Special Prediction'**
  String get sprecialpredictionlabel;

  /// Start Learning
  ///
  /// In en, this message translates to:
  /// **'Start Learning'**
  String get learninglabel;

  /// Let's Start something
  ///
  /// In en, this message translates to:
  /// **'Let\'s Start something'**
  String get oshodetailformtitle;

  /// Please give basic details
  ///
  /// In en, this message translates to:
  /// **'Please give basic details'**
  String get oshodetailformsubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'gu', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
