import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:citizen_aug25/screen/home.dart';
import 'package:citizen_aug25/Models/member_details_api.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:citizen_aug25/services/global_var.dart' as g; // <— alias import
class MemberDetails extends StatefulWidget {
  static String id = 'members_details';
  const MemberDetails({Key? key, required this.mem_id}) : super(key: key);
  final mem_id;
  @override
  State<MemberDetails> createState() => _MemberDetailsState();
}

class _MemberDetailsState extends State<MemberDetails> {
  var mem_id;
  List<MemberDetailsApi> postList = [];
  late Future<List<MemberDetailsApi>> fut_inst;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    mem_id = widget.mem_id;
    fut_inst = getPostApi(mem_id);
  }

  Future<List<MemberDetailsApi>> getPostApi(String memId) async {
    postList.clear();

    // Build URL from the simple global base
    final uri = Uri.parse('${g.d_url}/native_app/member_details.php')
        .replace(queryParameters: {
          'id': memId,
      't': DateTime.now().millisecondsSinceEpoch.toString(), // 👈 added timestamp
    }); // memId must be String



    debugPrint('GET $uri');

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        // API returns a single object for member details
        if (decoded is Map<String, dynamic>) {
          postList.add(MemberDetailsApi.fromJson(decoded));
        } else {
          debugPrint('Unexpected JSON shape from $uri');
        }
      } else {
        debugPrint('HTTP ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (e, st) {
      debugPrint('Member details API error: $e\n$st');
    }

    return postList;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void reloadMember(var id) {
    setState(() {
      mem_id = id;
      fut_inst = getPostApi(mem_id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0Xffffcf01),
        appBar: AppBar(
          backgroundColor: Color(0Xff00529c),
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_outlined, color: Colors.white),
          ),
          title: Text('Member Details', style: TextStyle(color: Colors.white)),
          actions: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, Home.id);
              },
              child: Icon(Icons.home, color: Colors.white),
            ),
          ],
        ),
        body: FutureBuilder(
          future: fut_inst,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: SpinKitRotatingCircle(
                  color: Colors.blueAccent,
                  size: 50.0,
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, color: Colors.red),
                    Text('Something went wrong.'),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          fut_inst = getPostApi(mem_id);
                        });
                      },
                      child: Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (snapshot.hasData && postList.isNotEmpty) {
              return buildMemberDetailsUI();
            } else {
              return Center(
                child: Text('No data found for this member.', style: TextStyle(fontSize: 16)),
              );
            }
          },
        ),
      ),
    );
  }

  Widget buildMemberDetailsUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Hero(
                                    tag: postList[0].id.toString(),
                                    child: Image.network(
                                      postList[0].imgUrl.toString(),
                                      height: 150.0,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Icon(Icons.broken_image),
                                    ),
                                  ),
                                  const SizedBox(height: 6.0),
                                  if(postList[0].membershipNo.toString()!='')Text('Membership No.:',
                                      style: TextStyle(fontSize: 12.0, color: Color(0Xff666666), fontWeight: FontWeight.bold)),
                                  if(postList[0].membershipNo.toString()!='')Text(postList[0].membershipNo?.toString() ?? '',
                                      style: TextStyle(fontSize: 12.0, color: Color(0Xff666666))),
                                  if(postList[0].joining.toString()!='')Text('Joined Lionism:',
                                      style: TextStyle(fontSize: 12.0, color: Color(0Xff666666), fontWeight: FontWeight.bold)),
                                  if(postList[0].joining.toString()!='')Text(postList[0].joining?.toString() ?? '',
                                      style: TextStyle(fontSize: 12.0, color: Color(0Xff666666))),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12.0),
                            Flexible(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(postList[0].name?.toString() ?? '',
                                      style: TextStyle(fontSize: 15.0, color: Color(0Xff00529c), fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 6.0),
                                  if(postList[0].bloodGroup.toString()!='')Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Color(0Xff00529c),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 6.0),
                                    child: Text('Blood Gr: ${postList[0].bloodGroup ?? ''}',
                                        style: TextStyle(fontSize: 14.0, color: Color(0Xffffcf01), fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(height: 6.0),
                                  if(postList[0].birthDate.toString()!='')Text('D.O.B.: ${postList[0].birthDate ?? ''}',
                                      style: TextStyle(fontSize: 14.0, color: Color(0Xff666666))),
                                  if(postList[0].marraigeDate.toString()!='')Text('D.O.M.: ${postList[0].marraigeDate ?? ''}',
                                      style: TextStyle(fontSize: 14.0, color: Color(0Xff666666))),
                                  const SizedBox(height: 8.0),
                                  if ((postList[0].spouseName?.trim().isNotEmpty ?? false))
                                    Text('Spouse :', style: TextStyle(fontSize: 14.0, color: Color(0Xffff0000))),
                                  if ((postList[0].spouseName?.trim().isNotEmpty ?? false))
                                    Text(postList[0].spouseName?.toString() ?? '',
                                        style: TextStyle(fontSize: 14.0, color: Color(0Xffff0000))),
                                  const SizedBox(height: 4.0),
                                  if ((postList[0].spouseMobile?.trim().isNotEmpty ?? false))
                                    Text('Contact: ${postList[0].spouseMobile ?? ''}',
                                        style: TextStyle(fontSize: 14.0, color: Color(0Xff666666))),
                                  if ((postList[0].spouseBloodGroup?.trim().isNotEmpty ?? false))
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Color(0Xff00529c),
                                      ),
                                      margin: EdgeInsets.symmetric(vertical: 4.0),
                                      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                                      child: Text('Blood Gr: ${postList[0].spouseBloodGroup ?? ''}',
                                          style: TextStyle(fontSize: 13.0, color: Color(0Xffffcf01), fontWeight: FontWeight.bold)),
                                    ),
                                  if ((postList[0].spouseBirth?.trim().isNotEmpty ?? false))
                                    Text('D.O.B.: ${postList[0].spouseBirth ?? ''}',
                                        style: TextStyle(fontSize: 13.0, color: Color(0Xff666666))),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Container(
            color: Color(0Xffffcf01),
            padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Office Address Section
                if(postList[0].officeAddressDet?.toString()!='')Expanded(
                  child: Container(
                    margin:EdgeInsets.symmetric(horizontal: 5.0),
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4.0,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Scrollbar(
                          thumbVisibility: true, // Always show scrollbar thumb
                          child: SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minHeight: constraints.maxHeight),
                              child: IntrinsicHeight(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.pin_drop, color: Color(0Xfff03a17)),
                                          SizedBox(width: 5.0),
                                          Flexible(
                                            child: Text(
                                              'Office Address',
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                color: Color(0Xffff0000),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 10.0),
                                    Text(
                                      postList[0].officeAddressCompany?.toString() ?? '',
                                      style: TextStyle(fontSize: 13.0, color: Color(0Xff2b364a)),
                                    ),
                                    Text(
                                      '${postList[0].officeAddressDet}',
                                      style: TextStyle(fontSize: 13.0, color: Color(0Xff2b364a)),
                                    ),
                                    /// Office Location Map Links
                                    if (postList[0].locOfc != null && postList[0].locOfc!.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: List.generate(
                                            postList[0].locOfc!.length,
                                                (index) {
                                              String label = postList[0].locOfc!.length == 1
                                                  ? "View On MAP"
                                                  : "MAP ${index + 1}";
                                              return GestureDetector(
                                                onTap: () async {
                                                  final Uri url = Uri.parse(postList[0].locOfc![index]);
                                                  if (await canLaunchUrl(url)) {
                                                    await launchUrl(url, mode: LaunchMode.externalApplication);
                                                  }
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                                  margin: EdgeInsets.symmetric(vertical: 4.0),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xffededfc),
                                                    borderRadius: BorderRadius.circular(8.0),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black26,
                                                        offset: Offset(0, 2),
                                                        blurRadius: 3.0,
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Icon(Icons.pin_drop, color: Colors.red, size: 18),
                                                      SizedBox(width: 6),
                                                      Flexible(
                                                        child: Text(
                                                          label,
                                                          style: TextStyle(
                                                            color: Colors.blue,
                                                            fontSize: 13.0,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ),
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
                          ),
                        );
                      },
                    ),
                  ),
                ),

                /// Vertical Divider
                Container(
                  height: 15.0,
                  color: Color(0Xffffcf01),
                ),

                /// Residential Address Section
                if(postList[0].residentAddress?.toString()!='')Expanded(
                  child: Container(
                    margin:EdgeInsets.symmetric(horizontal: 5.0),
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4.0,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Scrollbar(
                          thumbVisibility: true, // Always show scrollbar thumb
                          child: SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minHeight: constraints.maxHeight),
                              child: IntrinsicHeight(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.pin_drop, color: Color(0Xfff03a17)),
                                          SizedBox(width: 5.0),
                                          Flexible(
                                            child: Text(
                                              'Residence Address',
                                              style: TextStyle(
                                                fontSize: 14.0,
                                                color: Color(0Xffff0000),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 10.0),
                                    Text(
                                      [
                                        postList[0].residentAddress,
                                        postList[0].residentAddress2,
                                        postList[0].residentAddress3,
                                        postList[0].residentCity,
                                        postList[0].residentPin
                                      ]
                                          .where((part) => part != null && part.toString().trim().isNotEmpty)
                                          .map((part) => part.toString().trim())
                                          .join(', '),
                                      style: TextStyle(fontSize: 13.0, color: Color(0Xff2b364a)),
                                    ),

                                    /// Home Location Map Links
                                    if (postList[0].locRes != null && postList[0].locRes!.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: List.generate(
                                            postList[0].locRes!.length,
                                                (index) {
                                              String label = postList[0].locRes!.length == 1
                                                  ? "View On MAP"
                                                  : "MAP ${index + 1}";
                                              return GestureDetector(
                                                onTap: () async {
                                                  final Uri url = Uri.parse(postList[0].locRes![index]);
                                                  if (await canLaunchUrl(url)) {
                                                    await launchUrl(url, mode: LaunchMode.externalApplication);
                                                  }
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                                  margin: EdgeInsets.symmetric(vertical: 4.0),
                                                  decoration: BoxDecoration(
                                                    color: Color(0xffededfc),
                                                    borderRadius: BorderRadius.circular(8.0),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black26,
                                                        offset: Offset(0, 2),
                                                        blurRadius: 3.0,
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Icon(Icons.pin_drop, color: Colors.red, size: 18),
                                                      SizedBox(width: 6),
                                                      Flexible(
                                                        child: Text(
                                                          label,
                                                          style: TextStyle(
                                                            color: Colors.blue,
                                                            fontSize: 13.0,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ),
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



        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10.0, 20.0, 3.0, 10.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Scrollbar(
                  thumbVisibility: true, // 👈 Always show scrollbar thumb
                  radius: Radius.circular(6),
                  thickness: 6,
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if(postList[0].occupation.toString()!='')Row(
                              children: [
                                Icon(Icons.supervised_user_circle),
                                SizedBox(width: 5.0),
                                Flexible(
                                  child: Text(
                                    postList[0].occupation.toString(),
                                    style: TextStyle(fontSize: 16.0, color: Color(0Xff2b364a)),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.0),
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
                                          mainAxisSize: MainAxisSize.min,
                                          children: <Widget>[
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    makingPhoneCall(postList[0].mobile.toString());
                                                  },
                                                  child: Column(
                                                    children: [
                                                      Icon(FontAwesomeIcons.squarePhone, color: Colors.green, size: 50.0),
                                                      Text('Call', style: TextStyle(fontSize: 14.0)),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(width: 15.0),
                                                GestureDetector(
                                                  onTap: () {
                                                    sendWhatsapp(postList[0].mobile.toString());
                                                  },
                                                  child: Column(
                                                    children: [
                                                      Icon(FontAwesomeIcons.squareWhatsapp, color: Colors.green, size: 50.0),
                                                      Text('WhatsApp', style: TextStyle(fontSize: 14.0)),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(width: 15.0),
                                                GestureDetector(
                                                  onTap: () {
                                                    textMe(postList[0].mobile.toString());
                                                  },
                                                  child: Column(
                                                    children: [
                                                      Icon(FontAwesomeIcons.commentDots, color: Colors.green, size: 50.0),
                                                      Text('SMS', style: TextStyle(fontSize: 14.0)),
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
                                  Icon(Icons.phone, color: Colors.green),
                                  SizedBox(width: 5.0),
                                  Flexible(
                                    child: Text(
                                      postList[0].mobile.toString(),
                                      style: TextStyle(fontSize: 20.0, color: Color(0Xff150e9c)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 8.0),
                            GestureDetector(
                              onTap: () {
                                sendEmail(postList[0].email.toString());
                              },
                              child: Row(
                                children: [
                                  Icon(Icons.email, color: Color(0Xff473ff2)),
                                  SizedBox(width: 5.0),
                                  Flexible(
                                    child: Text(
                                      postList[0].email.toString(),
                                      style: TextStyle(fontSize: 16.0, color: Color(0Xff150e9c)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Place your other Expanded widgets here (Address, Contact, etc) just like above
        // I'm omitting for brevity but you can paste those exactly as you have them.
        if (postList.isNotEmpty)
          Container(
            height: 65.0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final prevId = postList[0].previous?.toString() ?? '0';
                      if (prevId != '0') {
                        reloadMember(prevId);
                      }
                    },
                    child: Container(
                      color: Color(0Xffff0000),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back, color: Color(0Xffffcf01)),
                          Text('Previous', style: TextStyle(fontSize: 20.0, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 2.0),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final nextId = postList[0].next?.toString() ?? '0';
                      if (nextId != '0') {
                        reloadMember(nextId);
                      }
                    },
                    child: Container(
                      color: Color(0Xffff0000),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Next', style: TextStyle(fontSize: 20.0, color: Colors.white)),
                          Icon(Icons.arrow_forward, color: Color(0Xffffcf01)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  void makingPhoneCall(phone) async {
    var url = Uri.parse("tel:$phone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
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
    launchUrl(emailLaunchUri);
  }

  void sendWhatsapp(num) {
    var url = Uri.parse("https://wa.me/$num");
    launchUrl(url);
  }

  textMe(String m) async {
    var uri = "sms:+$m?body=hello%20there";
    if (await canLaunch(uri)) {
      await launch(uri);
    } else {
      uri = 'sms:$m?body=hello%20there';
      if (await canLaunch(uri)) {
        await launch(uri);
      }
    }
  }
}
