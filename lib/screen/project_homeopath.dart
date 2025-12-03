import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;

class ProjectHomeopath extends StatefulWidget {
  static String id = 'project_homeopath';

  const ProjectHomeopath({super.key});

  @override
  State<ProjectHomeopath> createState() => _ProjectHomeopathState();
}

class _ProjectHomeopathState extends State<ProjectHomeopath> {
  List<dynamic> governingBody = [];
  bool isLoading = true;

  Future<void> fetchGoverningBody() async {
    final url =
    Uri.parse('https://morehost.co.in/citizen/native_app/p_homeo.php');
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
      debugPrint('Error fetching data: $e');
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
          'Fulbari Homeo Camp',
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

                /// --- Project Image ---
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "images/homeo.jpg",
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                /// --- Project Title ---
                const Center(
                  child: Text(
                    "Fulbari Homeo Camp",
                    style: TextStyle(
                      color: Color(0xFFB22222), // dark red / maroon
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                /// --- Initiative line ---
                const Center(
                  child: Text(
                    "An Initiative by Lions Club of Siliguri Citizen",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// --- Project Description ---
                const Text(
                  "The Fulbari Homeo Camp is a community health initiative organized by the Lions Club of Siliguri Citizen "
                      "to provide affordable and accessible homeopathic healthcare to the people of Fulbari and nearby areas. "
                      "The camp is held on every 4th Saturday of the month at the Fulbari Land premises.\n\n"
                      "This ongoing project reflects the club’s commitment to promoting health, wellness, and service to society. "
                      "Through the Fulbari Homeo Camp, the Lions Club aims to reach underprivileged families and ensure that quality medical "
                      "attention is available to all — free of cost, with compassion and care.",
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 20),

                /// --- Heading Section ---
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
                      "Fulbari Homeo Camp Committee",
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

                /// --- Data Section (from API) ---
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
                    'No committee data found.',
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
                    final postArr = body['member_post_arr'] ?? [];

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
                              final postName = post['name'] ?? '';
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
                                    /// --- Post Title (like PROJECT CHAIRMAN / COMMITTEE UNDER) ---
                                    Padding(
                                      padding:
                                      const EdgeInsets.only(
                                          bottom: 5.0),
                                      child: Text(
                                        postName,
                                        style: const TextStyle(
                                          color: Color(0xFF0066FF),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17.0,
                                        ),
                                      ),
                                    ),

                                    /// --- Members under this post ---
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
