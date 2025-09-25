import 'package:flutter/material.dart';
import 'package:citizen_aug25/services/global_var.dart';
import 'package:citizen_aug25/style.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/scheduler.dart';
import 'members_directory.dart';
import 'splash-screen.dart';
import 'package:citizen_aug25/screen/board_directors.dart';
import 'package:citizen_aug25/screen/roll-honour.dart';
import 'package:citizen_aug25/screen/list-of-committee.dart';
class Home extends StatefulWidget {
  static String id='home';
  @override
  State<Home> createState() => _HomeState();
}
class _HomeState extends State<Home> {
  @override
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  void initState() {
    // TODO: implement initState
    super.initState();
    if(loadScreen=='No')
    {
      setState(() {
        loadScreen='Loaded';
        print('Splash Screen Load');
      });


      SchedulerBinding.instance.addPostFrameCallback((_) {
        Navigator.pushNamed(context, SplashScreen.id);
      });


    }

  }
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0XFF00529c),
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
                          color: Color(0XFFf7ca65),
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
                                padding: EdgeInsets.symmetric(vertical: 10.0),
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
                                margin: EdgeInsets.symmetric(vertical: 30.0),
                                child: GestureDetector(
                                  onTap: () {
                                    _scaffoldKey.currentState?.openEndDrawer();
                                  },
                                  child: Icon(Icons.menu),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // MAIN CONTENT
                      Container(
                        decoration: BoxDecoration(color: Color(0XFF00529c)),
                        padding: EdgeInsets.symmetric(vertical: 15.0),
                        child: Column(
                          children: [

                            _buildButtonRow(
                              context,
                              titleLeft: 'Members\nDirectory',
                              onTapLeft: () =>Navigator.pushNamed(context, MembersDirectory.id),
                              titleRight: 'Board Of\nDirectors',
                              onTapRight: () => Navigator.pushNamed(context, BoardDirectors.id),
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'List of\nCommittees',
                              onTapLeft: () => Navigator.pushNamed(context, ListOfCommittee.id),
                              titleRight: 'Roll of\nHonour',
                              onTapRight: () => Navigator.pushNamed(context, RollHonour.id),
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'Events/\nActivities',
                              onTapLeft: () => {},
                              titleRight: 'Event\nCalendar',
                              onTapRight: () => {},
                            ),



                            _buildButtonRow(
                              context,
                              titleLeft: 'Members\nDirectory',
                              onTapLeft: () => {},
                              titleRight: 'Honorary\nMembers',
                              onTapRight: () => {},
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'Board Of\nDirectors',
                              onTapLeft: () => {},
                              titleRight: 'PST &\nVP Team',
                              onTapRight: () => {},
                            ),
                            _buildButtonRow(
                              context,
                              titleLeft: 'Events/\nActivities',
                              onTapLeft: () => {},
                              titleRight: 'Event\nCalendar',
                              onTapRight: () => {},
                            ),


                          ],
                        ),
                      ),


                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                        child: GestureDetector(
                          onTap: () {

                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFfcbd2f), Color(0xFFdc9902)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.emoji_events,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Lead Donors',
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
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                        child: GestureDetector(
                          onTap: () {

                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFfcbd2f), Color(0xFFdc9902)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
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



                      // FOOTER IMAGE AT THE BOTTOM
                      Spacer(), // Pushes this to the bottom when possible
                      Container(
                        width: double.infinity, // makes it full width
                        color: const Color(0XFFf7ca65),
                        child: Image.asset(
                          'images/crown-footer.png',
                          height: 100.0,
                          fit: BoxFit.cover, // optional: make it cover horizontally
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
      SizedBox(width: 5.0),
      Expanded(
        child: GestureDetector(
          onTap: onTapLeft,
          child: Container(
            decoration: front_border_left,
            padding: front_button_padding,
            margin: EdgeInsets.fromLTRB(0, 0, 5.0, 10.0),
            child: Center(
              child: Text(titleLeft, style: front_text_button, textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
      Container(
        width: 10.0,
        height: 50.0,
        decoration: BoxDecoration(
          border: Border(right: BorderSide(color: Color(0xFF7F7F7F))),
        ),
        margin: EdgeInsets.fromLTRB(0, 0, 10.0, 10.0),
      ),
      Expanded(
        child: GestureDetector(
          onTap: onTapRight,
          child: Container(
            decoration: front_border_right,
            padding: front_button_padding,
            margin: EdgeInsets.fromLTRB(10.0, 0, 5.0, 10.0),
            child: Center(
              child: Text(titleRight, style: front_text_button, textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
    ],
  );
}
