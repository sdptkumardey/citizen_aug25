import 'package:flutter/material.dart';

class SubClubInfo extends StatefulWidget {
  const SubClubInfo({super.key});

  @override
  State<SubClubInfo> createState() => _SubClubInfoState();
}

class _SubClubInfoState extends State<SubClubInfo> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0Xff00529c),
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context); // Direct back navigation
            },
            child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
          ),
          title: const Text(
            'Club Information',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Stack(
          children: [
            // 🔵 Background image with light overlay
            Opacity(
              opacity: 1,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("images/lion-international-bg.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
      
            // 🔵 Main content
            SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Lions Club of Siliguri Citizen - 322F',
                      style: TextStyle(
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0XFF9a0b01),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 15.0),
      
                    // 🔹 Club Basic Info
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: const Wrap(
                        children: [
                          Text(
                                "Club No. - 59377 | Zone - 10\n"
                                "Inaugurated on : 16-04-1997\n"
                                "Sponsored by : Lions Club of Siliguri\n"
                                "Active Members  : 122\n"
                                "LIFE - 5\n"
                                "PROGRESSIVE - 4 | DIAMOND - 33\n"
                                "DOUBLE DIAMOND - 11 \n PROGRESSIVE DIAMOND - 06\n"
                                "TRIPLE DIAMOND - 01",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0XFF11518a),
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20.0),
      
                    // 🔹 Heading
                    const Text(
                      'Club Sponsored by us:',
                      style: TextStyle(
                        fontSize: 25.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0XFF000000),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10.0),
      
                    // 🔹 Sponsored Clubs
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: const Wrap(
                        children: [
                          Text(
                            "Siliguri Citizens Tarang\n"
                                "Siliguri Sparsh\n"
                                "Siliguri City\n"
                                "Siliguri Uday\n"
                                "Siliguri Unnati\n"
                                "Uttorayon Centennial\n"
                                "Siliguri Lakshya\n"
                                "Siliguri Citizens Crown\n"
                                "Mal Town\n"
                                "Siliguri Unity\n"
                            ,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0XFF11518a),
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20.0),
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
