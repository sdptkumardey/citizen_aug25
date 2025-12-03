import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'home.dart';
import 'member_login.dart';
import 'member_profile_edit.dart';

class MemberProfile extends StatefulWidget {
  static String id = 'memberProfile';

  const MemberProfile({super.key});

  @override
  State<MemberProfile> createState() => _MemberProfileState();
}

class _MemberProfileState extends State<MemberProfile> {
  String userName = '';
  String email = '';
  String userId = '';
  Map<String, dynamic> profileData = {};
  bool isLoading = true;

  /// PHONE CALL
  makingPhoneCall(phone) async {
    var url = Uri.parse("tel:$phone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  /// EMAIL
  sendingMails(email) async {
    var url = Uri.parse("mailto:$email");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void sendEmail(email) {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': 'CallOut user Profile',
        'body': ''
      },
    );
    launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication);
  }

  /// WHATSAPP
  void sendWhatsapp(num) {
    var url = Uri.parse("https://wa.me/$num");
    launchUrl(url, mode: LaunchMode.externalApplication);
  }

  /// SMS
  textMe(String m) async {
    var uri = "sms:+$m?body=hello%20there";
    if (await canLaunch(uri)) {
      await launch(uri);
    } else {
      var uri2 = 'sms:$m?body=hello%20there';
      if (await canLaunch(uri2)) {
        await launch(uri2);
      } else {
        throw 'Could not launch $uri2';
      }
    }
  }

  @override
  void initState() {
    super.initState();
    print('app screen initialized');
    _loadUserData();
  }

  /// FETCH MEMBER PROFILE
  Future<void> _fetchProfileData() async {
    print('Loaded userId: $userId');
    final response = await http.get(
      Uri.parse('https://morehost.co.in/citizen/native_app/member_details.php?id=$userId&t=${DateTime.now().millisecondsSinceEpoch}'),
    );

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      setState(() {
        profileData = jsonResponse;
        isLoading = false;

        /// 👇 NEW LINE: Update userName from live API
        userName = jsonResponse['name'] ?? '';
      });
      print(profileData['name']);
    } else {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Server error')),
      );
    }
  }


  /// LOAD USER DATA FROM PREFS
  Future<void> _loadUserData() async {
    print('calling _loadUserData function');
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? '';
      email = prefs.getString('email') ?? '';
      userId = prefs.getString('userId') ?? '';
    });
    _fetchProfileData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0Xffffcf01),
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Home()),
          ),
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: Text(
          userName.isNotEmpty ? userName : 'Welcome',
          style: const TextStyle(color: Colors.white, fontSize: 16.0),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const EditMemberProfilePage()));
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(Icons.edit, color: Colors.white),
            ),
          ),
          GestureDetector(
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              Navigator.pushReplacementNamed(context, MemberLogin.id);
            },
            child: const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.logout, color: Colors.white),
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// HEADER SECTION
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(10.0, 10.0, 3.0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Hero(
                          tag: profileData['id'].toString(),
                          child: Image.network(
                            profileData['img_url'].toString(),
                            height: 150.0,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        const Text('Membership No.:',
                            style: TextStyle(
                                fontSize: 12.0,
                                color: Color(0Xff666666),
                                fontWeight: FontWeight.bold)),
                        Text(profileData['membership_no'].toString(),
                            style: const TextStyle(
                                fontSize: 12.0, color: Color(0Xff666666))),
                        const Text('Joined Lionism:',
                            style: TextStyle(
                                fontSize: 12.0,
                                color: Color(0Xff666666),
                                fontWeight: FontWeight.bold)),
                        Text(profileData['lion_date'].toString(),
                            style: const TextStyle(
                                fontSize: 12.0, color: Color(0Xff666666))),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(5.0, 10.0, 0, 2.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140.0,
                          child: Text(profileData['name'].toString(),
                              style: const TextStyle(
                                  fontSize: 15.0,
                                  color: Color(0Xff00529c),
                                  fontWeight: FontWeight.bold)),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: const Color(0Xff00529c),
                          ),
                          height: 33.0,
                          margin: const EdgeInsets.symmetric(vertical: 5.0),
                          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5.0),
                          child: Text('Blood Gr : ${profileData['blood_group']}',
                              style: const TextStyle(
                                  fontSize: 16.0,
                                  color: Color(0Xffffcf01),
                                  fontWeight: FontWeight.bold)),
                        ),
                        Text('D.O.B. : ${profileData['birth_date']}',
                            style: const TextStyle(fontSize: 16.0, color: Color(0Xff666666))),
                        Text('D.O.M. : ${profileData['marraige_date']}',
                            style: const TextStyle(fontSize: 16.0, color: Color(0Xff666666))),
                        const Text('Spouse : ',
                            style: TextStyle(fontSize: 15.0, color: Color(0Xffff0000))),
                        Text(profileData['spouse_name'].toString(),
                            style: const TextStyle(fontSize: 15.0, color: Color(0Xffff0000))),
                        Text('Contact : ${profileData['spouse_mobile']}',
                            style: const TextStyle(fontSize: 16.0, color: Color(0Xff666666))),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: const Color(0Xff00529c),
                          ),
                          height: 26.0,
                          margin: const EdgeInsets.symmetric(vertical: 2.0),
                          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 3.0),
                          child: Text('Blood Gr : ${profileData['spouse_blood_group']}',
                              style: const TextStyle(
                                  fontSize: 13.0,
                                  color: Color(0Xffffcf01),
                                  fontWeight: FontWeight.bold)),
                        ),
                        Text('D.O.B. : ${profileData['spouse_birth']}',
                            style: const TextStyle(fontSize: 14.0, color: Color(0Xff666666))),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// ADDRESS SECTION
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// OFFICE ADDRESS
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 4.0),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.pin_drop, color: Color(0Xfff03a17)),
                              SizedBox(width: 5.0),
                              Text('Office Address',
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      color: Color(0Xffff0000),
                                      fontWeight: FontWeight.bold))
                            ],
                          ),
                          const SizedBox(height: 5.0),
                          Text(profileData['office_address_company'].toString(),
                              style: const TextStyle(fontSize: 12.0, color: Color(0Xff2b364a))),
                          Text(
                            '${profileData['office_address_det']}, ${profileData['office_city']} , Pin-${profileData['office_pin']}',
                            style: const TextStyle(fontSize: 12.0, color: Color(0Xff2b364a)),
                          ),

                          // Office Map Links
                          if (profileData['loc_ofc'] != null &&
                              profileData['loc_ofc']!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(
                                  profileData['loc_ofc']!.length,
                                      (index) {
                                    String label = profileData['loc_ofc']?.length == 1
                                        ? "View On MAP"
                                        : "MAP ${index + 1}";
                                    return GestureDetector(
                                      onTap: () async {
                                        final Uri url =
                                        Uri.parse(profileData['loc_ofc']![index]);
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(url,
                                              mode: LaunchMode.externalApplication);
                                        } else {
                                          print("Could not launch $url");
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 3.0),
                                        margin: const EdgeInsets.symmetric(vertical: 3.0),
                                        decoration: BoxDecoration(
                                          color: const Color(0xffededfc),
                                          borderRadius: BorderRadius.circular(8.0),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Colors.black26,
                                              offset: Offset(0, 2),
                                              blurRadius: 4.0,
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.pin_drop,
                                                color: Colors.red, size: 18),
                                            const SizedBox(width: 8),
                                            Text(label,
                                                style: const TextStyle(
                                                    color: Colors.blue,
                                                    fontSize: 13.0,
                                                    fontWeight: FontWeight.w600)),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  Container(width: 10.0, color: const Color(0Xffffcf01)),

                  /// RESIDENTIAL ADDRESS
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 4.0),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.pin_drop, color: Color(0Xfff03a17)),
                              SizedBox(width: 5.0),
                              Text('Residential Address',
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      color: Color(0Xffff0000),
                                      fontWeight: FontWeight.bold))
                            ],
                          ),
                          const SizedBox(height: 5.0),
                          Text(profileData['resident_address'].toString(),
                              style: const TextStyle(fontSize: 12.0, color: Color(0Xff2b364a))),

                          // Residential Map Links
                          if (profileData['loc_res'] != null &&
                              profileData['loc_res']!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 5.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(
                                  profileData['loc_res']!.length,
                                      (index) {
                                    String label = profileData['loc_res']?.length == 1
                                        ? "View On MAP"
                                        : "MAP ${index + 1}";
                                    return GestureDetector(
                                      onTap: () async {
                                        final Uri url =
                                        Uri.parse(profileData['loc_res']![index]);
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(url,
                                              mode: LaunchMode.externalApplication);
                                        } else {
                                          print("Could not launch $url");
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 3.0),
                                        margin: const EdgeInsets.symmetric(vertical: 3.0),
                                        decoration: BoxDecoration(
                                          color: const Color(0xffededfc),
                                          borderRadius: BorderRadius.circular(8.0),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Colors.black26,
                                              offset: Offset(0, 2),
                                              blurRadius: 4.0,
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.pin_drop,
                                                color: Colors.red, size: 18),
                                            const SizedBox(width: 8),
                                            Text(label,
                                                style: const TextStyle(
                                                    color: Colors.blue,
                                                    fontSize: 13.0,
                                                    fontWeight: FontWeight.w600)),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// CONTACT + EMAIL SECTION
            Expanded(
              child: Container(
                margin: const EdgeInsets.fromLTRB(10.0, 20.0, 3.0, 10.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.supervised_user_circle),
                        const SizedBox(width: 5.0),
                        Text(profileData['occupation'].toString(),
                            style: const TextStyle(
                                fontSize: 16.0, color: Color(0Xff2b364a))),
                      ],
                    ),
                    const SizedBox(height: 8.0),

                    /// PHONE ACTIONS (Call/WhatsApp/SMS)
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet<void>(
                          context: context,
                          builder: (BuildContext context) {
                            return SizedBox(
                              height: 200,
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            makingPhoneCall(profileData['mobile'].toString());
                                          },
                                          child: Column(
                                            children: const [
                                              Icon(FontAwesomeIcons.squarePhone,
                                                  color: Colors.green, size: 50.0),
                                              Text('Call',
                                                  style: TextStyle(fontSize: 14.0)),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 15.0),
                                        GestureDetector(
                                          onTap: () {
                                            sendWhatsapp(profileData['mobile'].toString());
                                          },
                                          child: Column(
                                            children: const [
                                              Icon(FontAwesomeIcons.squareWhatsapp,
                                                  color: Colors.green, size: 50.0),
                                              Text('WhatsApp',
                                                  style: TextStyle(fontSize: 14.0)),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 15.0),
                                        GestureDetector(
                                          onTap: () {
                                            textMe(profileData['mobile'].toString());
                                          },
                                          child: Column(
                                            children: const [
                                              Icon(FontAwesomeIcons.commentDots,
                                                  color: Colors.green, size: 50.0),
                                              Text('SMS',
                                                  style: TextStyle(fontSize: 14.0)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Row(
                        children: [
                          const Icon(Icons.phone, color: Colors.green),
                          const SizedBox(width: 5.0),
                          Text(profileData['mobile'].toString(),
                              style: const TextStyle(
                                  fontSize: 20.0, color: Color(0Xff150e9c))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8.0),

                    /// EMAIL
                    GestureDetector(
                      onTap: () {
                        sendEmail(profileData['email'].toString());
                      },
                      child: Row(
                        children: [
                          const Icon(Icons.email, color: Color(0Xff473ff2)),
                          const SizedBox(width: 5.0),
                          Text(profileData['email'].toString(),
                              style: const TextStyle(
                                  fontSize: 16.0, color: Color(0Xff150e9c))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
