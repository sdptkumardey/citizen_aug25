// main.dart
import 'dart:convert';
import 'package:citizen_aug25/screen/event.dart';
import 'package:citizen_aug25/screen/meeting.dart';
import 'package:citizen_aug25/screen/mjf.dart';
import 'package:citizen_aug25/screen/project_alcps.dart';
import 'package:citizen_aug25/screen/project_home.dart';
import 'package:citizen_aug25/screen/project_homeopath.dart';
import 'package:citizen_aug25/screen/project_sui_dhaga.dart';
import 'package:citizen_aug25/screen/sub_birthday.dart';
import 'package:citizen_aug25/screen/sub_dff.dart';
import 'package:citizen_aug25/services/global_var.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

// Screens
import 'screen/home.dart';
import 'package:citizen_aug25/screen/members_directory.dart';
import 'package:citizen_aug25/screen/member_details.dart';
import 'package:citizen_aug25/screen/board_directors.dart';
import 'screen/splash-screen.dart';
import 'package:citizen_aug25/screen/roll-honour.dart';
import 'package:citizen_aug25/screen/list-of-committee.dart';
import 'package:citizen_aug25/screen/member_login.dart';
import 'package:citizen_aug25/screen/member_profile.dart';

// --------------------------
// GLOBALS
// --------------------------
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Background notification handler (must be top-level)
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('📩 Handling a background message: ${message.messageId}');
}

// Request notification permission
Future<void> requestNotificationPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  if (await Permission.notification.isDenied) {
    await Permission.notification.request();
  }

  print('🔔 Notification permission: ${settings.authorizationStatus}');
}

// Navigation handler for notification taps
void _handleNotificationNavigation(Map<String, dynamic> data) {
  String? screen = data['screen'];
  navigatorKey.currentState?.pushNamed(
    {
      'home': Home.id,
      'member': MembersDirectory.id,
      'event': CitizenEventPage.id,
      'birthday': SubBirthday.id,
      'meeting': MeetingPage.id,
    }[screen] ?? Home.id,
  );
}

// --------------------------
// MAIN
// --------------------------
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Register background handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Initialize local notifications
  const AndroidInitializationSettings initSettingsAndroid =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initSettings = InitializationSettings(
    android: initSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      if (response.payload != null) {
        Map<String, dynamic> data = jsonDecode(response.payload!);
        _handleNotificationNavigation(data);
      }
    },
  );

  // Request permission (Android 13+ & iOS)
  await requestNotificationPermission();

  // Lock to portrait mode
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MyApp());
}

// --------------------------
// APP WIDGET
// --------------------------
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    // Subscribe to a topic (optional)
    FirebaseMessaging.instance.subscribeToTopic('all');

    // Foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = notification?.android;

      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'high_importance_channel',
              'High Importance Notifications',
              channelDescription: 'Citizen app notifications channel.',
              importance: Importance.max,
              priority: Priority.high,
              ticker: 'ticker',
            ),
          ),
          payload: jsonEncode(message.data),
        );
      }
    });

    // When app opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('📲 App opened via notification: ${message.messageId}');
      _handleNotificationNavigation(message.data);
    });

    // When app opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        print('🚀 App launched from notification: ${message.messageId}');
        _handleNotificationNavigation(message.data);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Siliguri Citizen',
      debugShowCheckedModeBanner: false,
      initialRoute: Home.id,
      routes: {
        Home.id: (context) => Home(),
        SplashScreen.id: (context) => SplashScreen(),
        MembersDirectory.id: (context) => MembersDirectory(),
        BoardDirectors.id: (context) => BoardDirectors(),
        RollHonour.id: (context) => RollHonour(),
        ListOfCommittee.id: (context) => ListOfCommittee(),
        ProjectHome.id: (context) => const ProjectHome(),
        ProjectAlcps.id: (context) => const ProjectAlcps(),
        ProjectSuidhaga.id: (context) => const ProjectSuidhaga(),
        ProjectHomeopath.id: (context) => const ProjectHomeopath(),
        SubDff.id: (context) => const SubDff(),
        Mjf.id: (context) => const Mjf(),
        MemberLogin.id: (context) => const MemberLogin(),
        MemberProfile.id: (context) => const MemberProfile(),
        CitizenEventPage.id: (context) => const CitizenEventPage(),
        MeetingPage.id: (context) => const MeetingPage(),
        SubBirthday.id: (context) => const SubBirthday(),
      },
    );
  }
}
