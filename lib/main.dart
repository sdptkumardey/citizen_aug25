// main.dart
import 'package:citizen_aug25/services/global_var.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screen/home.dart';
import 'package:citizen_aug25/screen/members_directory.dart';
import 'package:citizen_aug25/screen/member_details.dart';
import 'package:citizen_aug25/screen/board_directors.dart';
import 'screen/splash-screen.dart';
import 'package:citizen_aug25/screen/roll-honour.dart';
import 'package:citizen_aug25/screen/list-of-committee.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // <-- initialize bindings first
  //await AppGlobals.init(); // <-- load persisted apiBase before any API hit
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD API',
      initialRoute: Home.id,
      routes: {
        Home.id: (context) => Home(),
        SplashScreen.id: (context) => SplashScreen(),
        MembersDirectory.id: (context) => MembersDirectory(),
        BoardDirectors.id: (context) => BoardDirectors(),
        RollHonour.id: (context) => RollHonour(),
        ListOfCommittee.id: (context) => ListOfCommittee(),
      },
    );
  }
}
