import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;

class ProjectAlcps extends StatefulWidget {
  static String id = 'project_alcps';

  const ProjectAlcps({super.key});

  @override
  State<ProjectAlcps> createState() => _ProjectAlcpsState();
}

class _ProjectAlcpsState extends State<ProjectAlcps> {
  List<dynamic> governingBody = [];
  bool isLoading = true;

  Future<void> fetchGoverningBody() async {
    final url =
    Uri.parse('https://morehost.co.in/citizen/native_app/school_gbm.php');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          governingBody = data;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      debugPrint('Error fetching governing body: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchGoverningBody();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00529C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Amarpati Lions Citizens Public School',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                /// --- School Image ---
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "images/p_school.jpg",
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                /// --- Mandela Quote ---
                const Text(
                  'Nelson Mandela said "No country can really develop until its citizens are educated."',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.brown,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 16),

                /// --- School Description ---
                const Text(
                  "At ALCPS we believe that education is the birth right of every child, not the privilege of a fortunate few. "
                      "Located in the serene and pollution free ambience yet very close to the heart of the bustling city, we are here "
                      "to prepare our children not only to face the challenges of the future but also contribute towards the development of the nation.\n\n"
                      "ALCPS provides its students with spacious classrooms, trained and dedicated teaching faculty members who are being constantly guided by our expert advisors. "
                      "We also provide convenient bus services in and around Siliguri. To all those parents who have trusted us with the most valuable people of their lives, "
                      "we are thankful and assure them that OUR children will have an enriching school life with us. I am looking forward to making ALCPS the best experience for our children.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 16),

                /// --- Homework Policy ---
                const Text(
                  'Our school implements and follows "No Home Work Policies" for class I and II',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.brown,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 15),

                /// --- Sub-heading ---
                Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.black54, width: 1),
                      bottom: BorderSide(color: Colors.black54, width: 1),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  margin: const EdgeInsets.only(top: 10.0),
                  child: const Center(
                    child: Text(
                      "School Governing Body (SGB) for the term 2025-26",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                /// --- Governing Body Data ---
                isLoading
                    ? const Center(
                  child: SpinKitRotatingCircle(
                    color: Colors.blueAccent,
                    size: 50.0,
                  ),
                )
                    : governingBody.isEmpty
                    ? const Center(
                  child: Text(
                    'No governing body data found.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                )
                    : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: governingBody.length,
                  itemBuilder: (context, index) {
                    final body = governingBody[index];
                    final postArr =
                        body['member_post_arr'] ?? [];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (postArr.isNotEmpty)
                          ListView.builder(
                            shrinkWrap: true,
                            physics:
                            const NeverScrollableScrollPhysics(),
                            itemCount: postArr.length,
                            itemBuilder: (context, pIndex) {
                              final post = postArr[pIndex];
                              final members =
                                  post['member_post_person'] ?? [];

                              return Container(
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Color(0xFFf03a17),
                                      width: 1.0,
                                    ),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10.0,
                                  horizontal: 12.0,
                                ),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 5.0),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    if (members.isNotEmpty)
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                        const NeverScrollableScrollPhysics(),
                                        itemCount: members.length,
                                        itemBuilder:
                                            (context, mIndex) {
                                          final member =
                                          members[mIndex];
                                          final fullName =
                                              member['full_name'] ??
                                                  '';

                                          return Padding(
                                            padding:
                                            const EdgeInsets
                                                .symmetric(
                                              vertical: 2.0,
                                            ),
                                            child: Text(
                                              '${mIndex + 1}. $fullName',
                                              textAlign:
                                              TextAlign.center,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize: 16.0,
                                              ),
                                            ),
                                          );
                                        },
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

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
