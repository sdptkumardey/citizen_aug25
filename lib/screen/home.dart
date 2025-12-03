import 'package:citizen_aug25/screen/project_home.dart';
import 'package:citizen_aug25/screen/sub-club-info.dart';
import 'package:citizen_aug25/screen/sub_birthday.dart';
import 'package:citizen_aug25/screen/sub_blood_group.dart';
import 'package:citizen_aug25/screen/sub_dff.dart';
import 'package:citizen_aug25/screen/sub_flag_salutation.dart';
import 'package:citizen_aug25/screen/sub_invocation.dart';
import 'package:citizen_aug25/screen/sub_peace_prayer.dart';
import 'package:flutter/material.dart';
import 'package:citizen_aug25/services/global_var.dart';
import 'package:citizen_aug25/style.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/scheduler.dart';
import 'charter_member.dart';
import 'contact_issue.dart';
import 'deceased_member.dart';
import 'event.dart';
import 'event_calendar.dart';
import 'global_leader.dart';
import 'meeting.dart';
import 'members_directory.dart';
import 'mjf.dart';
import 'splash-screen.dart';
import 'package:citizen_aug25/screen/board_directors.dart';
import 'package:citizen_aug25/screen/roll-honour.dart';
import 'package:citizen_aug25/screen/list-of-committee.dart';
import 'package:citizen_aug25/screen/member_login.dart';
import 'package:citizen_aug25/screen/member_profile.dart';

class Home extends StatefulWidget {
  static String id = 'home';
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    if (loadScreen == 'No') {
      setState(() {
        loadScreen = 'Loaded';
        print('Splash Screen Load');
      });

      SchedulerBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamed(context, SplashScreen.id);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0XFF00529c),
        endDrawer: Drawer(
          child: ListView(
            padding: const EdgeInsets.all(0),
            children: [
              ListTile(
                tileColor: const Color(0XFFdfdfde),
                leading: const Icon(Icons.home),
                title: const Text(' Home '),
                onTap: () {
                  Navigator.pop(context);
                },
                trailing: const Icon(Icons.cancel, color: Colors.red,),
              ),
              ListTile(
                leading: const Icon(Icons.arrow_circle_right_rounded),
                title: const Text(' Club Information '),
                onTap: () {
                  Navigator.pop(context); // closes the drawer first
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubClubInfo()),
                  );
                },
              ),
              const ListTile(
                tileColor: Color(0XFFededed),
                leading: Icon(Icons.assistant),
                title: Text(' Rites & Rituals '),
              ),
              ListTile(
                leading: const Padding(
                  padding: EdgeInsets.only(left: 12.0),
                  child: Icon(Icons.arrow_circle_right_rounded),
                ),
                title: const Text(' Invocation '),
                onTap: () {
                  Navigator.pop(context); // closes drawer
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubInvocation()),
                  );
                },
              ),
              ListTile(
                leading: const Padding(
                  padding: EdgeInsets.only(left: 12.0),
                  child: Icon(Icons.arrow_circle_right_rounded),
                ),
                title: const Text(' Peace Prayer '),
                onTap: () {
                  Navigator.pop(context); // close drawer
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubPeacePrayer()),
                  );
                },

              ),
              ListTile(
                leading: const Padding(
                  padding: EdgeInsets.only(left: 12.0),
                  child: Icon(Icons.arrow_circle_right_rounded),
                ),
                title: const Text(' Flag Salutation '),
                onTap: () {
                  Navigator.pop(context); // Close the drawer first
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubFlagSalutation()),
                  );
                },
              ),
              const Divider(thickness: 1),
              ListTile(
                leading: const Icon(Icons.account_circle),
                title: const Text(' Deceased Members '),
                onTap: () {
                  Navigator.pop(context); // close drawer first
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DeceasedMember()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.account_box),
                title: const Text(' DFF Members '),
                onTap: () {
                  Navigator.pushNamed(context, SubDff.id);
                },
              ),
              ListTile(
                leading: const Icon(Icons.account_box),
                title: const Text(' MJF Members '),
                onTap: () {
                  Navigator.pushNamed(context, Mjf.id);
                },
              ),
              ListTile(
                leading: Icon(Icons.water_drop, color: Colors.red),
                title: Text(' Members Blood Group '),
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SubBloodGroup()),
                  );
                },
              ),





              ListTile(
                leading: const Icon(Icons.person_outline, color: Colors.blueAccent),
                title: const Text(' Update My Profile '),
                onTap: () async {
                  Navigator.pop(context); // close drawer first

                  final prefs = await SharedPreferences.getInstance();
                  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
                  final userType = prefs.getString('userType') ?? '';

                  if (isLoggedIn && userType == 'member') {
                    // ✅ Go to Member Profile if logged in
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MemberProfile()),
                    );
                  } else {
                    // 🚪 Redirect to Login if not logged in
                    Navigator.pushNamed(context, MemberLogin.id);
                  }
                },
              ),





              ListTile(
                leading: const Icon(Icons.spatial_audio_off),
                title: const Text(' Report Us App Issues '),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ContactIssue()),
                  );
                },
              ),
            ],
          ),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // HEADER
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0XFFf7ca65),
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.elliptical(
                              MediaQuery.of(context).size.width,
                              30.0,
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                padding:
                                const EdgeInsets.symmetric(vertical: 10.0),
                                child: Image.asset(
                                  'images/logo2.png',
                                  height: 100.0,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Container(
                                child: Image.asset(
                                  'images/logo-4.png',
                                  height: 190.0,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                margin:
                                const EdgeInsets.symmetric(vertical: 30.0),
                                child: GestureDetector(
                                  onTap: () {
                                    _scaffoldKey.currentState?.openEndDrawer();
                                  },
                                  child: const Icon(Icons.menu),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // MAIN CONTENT
                      Container(
                        decoration:
                        const BoxDecoration(color: Color(0XFF00529c)),
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Column(
                          children: [
                            _buildButtonRow(
                              context,
                              titleLeft: 'Members\nDirectory',
                              onTapLeft: () => Navigator.pushNamed(
                                  context, MembersDirectory.id),
                              titleRight: 'Board Of\nDirectors',
                              onTapRight: () => Navigator.pushNamed(
                                  context, BoardDirectors.id),
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'List of\nCommittees',
                              onTapLeft: () => Navigator.pushNamed(
                                  context, ListOfCommittee.id),
                              titleRight: 'Roll of\nHonour',
                              onTapRight: () =>
                                  Navigator.pushNamed(context, RollHonour.id),
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'Events/\nActivities',
                              onTapLeft: () => {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const CitizenEventPage()),
                                )
                              },
                              titleRight: 'Event\nCalendar',
                              onTapRight: () => {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                      const EventCalendar()),
                                )
                              },
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'Meeting\nInfo',
                              onTapLeft: () => {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                      const MeetingPage()),
                                )
                              },
                              titleRight: 'Global & District\n322F Leaders',
                              onTapRight: () => {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                      const GlobalLeader()),
                                )
                              },
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'Charter\nMembers',
                              onTapLeft: () => {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                      const CharterMembers()),
                                )
                              },
                              titleRight: 'Permanent\nProjects',
                              onTapRight: () {
                                Navigator.pushNamed(
                                    context, ProjectHome.id);
                              },
                            ),
                          ],
                        ),
                      ),



                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 10.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SubBirthday()),
                            );

                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 20),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFfcbd2f), Color(0xFFdc9902)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.cakeCandles,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Birthday & Anniversary',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),



                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 10.0),
                        child: GestureDetector(
                          onTap: () {
                            _scaffoldKey.currentState?.openEndDrawer();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 20),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFfcbd2f), Color(0xFFdc9902)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.expand_more_rounded,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Other Options',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),



                      // FOOTER IMAGE
                      const Spacer(),
                      Container(
                        width: double.infinity,
                        color: const Color(0XFFf7ca65),
                        child: Image.asset(
                          'images/crown-footer.png',
                          height: 100.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget _buildButtonRow(BuildContext context,
    {required String titleLeft,
      required VoidCallback onTapLeft,
      required String titleRight,
      required VoidCallback onTapRight}) {
  return Row(
    children: [
      const SizedBox(width: 5.0),
      Expanded(
        child: GestureDetector(
          onTap: onTapLeft,
          child: Container(
            decoration: front_border_left,
            padding: front_button_padding,
            margin: const EdgeInsets.fromLTRB(0, 0, 5.0, 10.0),
            child: Center(
              child: Text(titleLeft,
                  style: front_text_button, textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
      Container(
        width: 10.0,
        height: 50.0,
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(color: Color(0xFF7F7F7F))),
        ),
        margin: const EdgeInsets.fromLTRB(0, 0, 10.0, 10.0),
      ),
      Expanded(
        child: GestureDetector(
          onTap: onTapRight,
          child: Container(
            decoration: front_border_right,
            padding: front_button_padding,
            margin: const EdgeInsets.fromLTRB(10.0, 0, 5.0, 10.0),
            child: Center(
              child: Text(titleRight,
                  style: front_text_button, textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
    ],
  );
}
