import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'member_details.dart';

class SubBirthday extends StatefulWidget {
  static const String id = 'subbirthday'; // ✅ Add this line
  const SubBirthday({super.key});

  @override
  State<SubBirthday> createState() => _SubBirthdayState();
}

class _SubBirthdayState extends State<SubBirthday> {
  late Future<List<dynamic>> futData;
  List<dynamic> postList = [];

  Future<List<dynamic>> getPostApi() async {
    final response = await http.get(
      Uri.parse(
          'https://morehost.co.in/citizen/native_app/sub_birthday.php?t=${DateTime.now().millisecondsSinceEpoch}'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body.toString());
      postList = data;
      return postList;
    } else {
      throw Exception('Failed to load data');
    }
  }

  @override
  void initState() {
    super.initState();
    futData = getPostApi();
  }

  int activeIndex = 0;
  final CarouselSliderController controller = CarouselSliderController();

  void toggleMonthDisplay(int i, bool currentValue) {
    setState(() {
      postList[0]['data'][i]['display'] = !currentValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Birthday & Anniversary',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: futData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SpinKitRotatingCircle(
                color: Colors.blueAccent,
                size: 50.0,
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data available"));
          }

          final data = snapshot.data!;
          final imgArr = data[0]['img_arr'] ?? [];

          return ListView(
            children: [
              // 🔹 Centered Portrait slider
              if (imgArr.isNotEmpty)
                CarouselSlider.builder(
                  carouselController: controller,
                  itemCount: imgArr.length,
                  itemBuilder: (context, index, realIndex) {
                    final item = imgArr[index];
                    final String type = item['type'] ?? '';
                    final String memName = item['mem_name'] ?? '';
                    final String wifeName = item['wife_name'] ?? '';

                    String assetImage = 'images/b1.jpg';
                    String displayText = '';

                    if (type == 'BDAY') {
                      assetImage = 'images/b1.jpg';
                      displayText = memName;
                    } else if (type == 'MDAY') {
                      assetImage = 'images/m1.jpg';
                      displayText = "$memName & $wifeName";
                    }

                    return buildCenteredSlide(displayText, assetImage);
                  },
                  options: CarouselOptions(
                    height: 320,
                    autoPlay: true,
                    viewportFraction: 0.85,
                    enlargeCenterPage: true,
                    enlargeStrategy: CenterPageEnlargeStrategy.height,
                    autoPlayAnimationDuration: const Duration(seconds: 2),
                    onPageChanged: (index, reason) =>
                        setState(() => activeIndex = index),
                  ),
                ),

              // 🔹 Month-wise listing
              if (data[0]['data'] != null)
                ListView.builder(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemCount: data[0]['data'].length,
                  itemBuilder: (context, index) {
                    final month = data[0]['data'][index];
                    final String monthName = month['month_name'] ?? '';
                    final bool display = month['display'] ?? false;
                    final List<dynamic> days = month['day_arr'] ?? [];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        GestureDetector(
                          onTap: () => toggleMonthDisplay(index, display),
                          child: Container(
                            color: const Color(0XFFd7a533),
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  monthName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0,
                                  ),
                                ),
                                Icon(
                                  display
                                      ? Icons.arrow_circle_up
                                      : Icons.expand_circle_down,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (display)
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const ClampingScrollPhysics(),
                            itemCount: days.length,
                            itemBuilder: (context, dIndex) {
                              final day = days[dIndex];
                              final dayNum = day['day'].toString();
                              final List<dynamic> birthArr =
                                  day['birth_arr'] ?? [];

                              return Container(
                                margin: const EdgeInsets.only(bottom: 5.0),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                        color: Colors.yellow.shade700),
                                  ),
                                  color: const Color(0XFFffcf01),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 70,
                                      color: const Color(0XFFffcf01),
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        children: [
                                          Text(
                                            dayNum,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 32),
                                          ),
                                          Text(
                                            monthName,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        color: Colors.white,
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: birthArr.map((person) {
                                            final String type =
                                                person['type'] ?? '';
                                            final String name =
                                                person['name'] ?? '';
                                            final String wifeName =
                                                person['wife_name'] ?? '';
                                            final String memId =
                                                person['member']?.toString() ??
                                                    '';
                                            final int numLink = int.tryParse(
                                                person['num_link']
                                                    ?.toString() ??
                                                    '0') ??
                                                0;

                                            if (type == 'bday') {
                                              return ListTile(
                                                dense: true,
                                                leading: const Icon(Icons.cake,
                                                    color: Colors.orange),
                                                title: Text(name,
                                                    style: const TextStyle(
                                                        fontSize: 14)),
                                                onTap: () {
                                                  if (numLink > 0) {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            MemberDetails(
                                                                mem_id: memId),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            } else if (type == 'aday') {
                                              return ListTile(
                                                dense: true,
                                                leading: const Icon(
                                                    Icons.favorite,
                                                    color: Colors.purple),
                                                title: Text(
                                                    "$name & $wifeName",
                                                    style: const TextStyle(
                                                        fontSize: 14)),
                                                onTap: () {
                                                  if (numLink > 0) {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            MemberDetails(
                                                                mem_id: memId),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            }
                                            return const SizedBox.shrink();
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                      ],
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }

  // 🔸 Centered text on image slide
  Widget buildCenteredSlide(String text, String assetImage) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(assetImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: ShaderMask(
          shaderCallback: (Rect bounds) => const LinearGradient(
            colors: [
              Color(0xFF004AAD),
              Color(0xFF9C27B0),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 1.0,
              shadows: [
                Shadow(
                  offset: Offset(1, 1),
                  blurRadius: 3,
                  color: Colors.black26,
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
