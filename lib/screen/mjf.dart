import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;

class Mjf extends StatefulWidget {
  static String id = 'mjf';

  const Mjf({super.key});

  @override
  State<Mjf> createState() => _MjfState();
}

class _MjfState extends State<Mjf> {
  List<dynamic> mjfData = [];
  bool isLoading = true;

  Future<void> fetchMjfData() async {
    final url =
    Uri.parse('https://morehost.co.in/citizen/native_app/sub_mjf1.php?t=${DateTime.now().millisecondsSinceEpoch}');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          mjfData = data;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load MJF data');
      }
    } catch (e) {
      debugPrint('Error fetching MJF data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchMjfData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00529C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'MJF Members',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: isLoading
              ? const Center(
            child: SpinKitRotatingCircle(
              color: Colors.blueAccent,
              size: 50.0,
            ),
          )
              : mjfData.isEmpty
              ? const Center(
            child: Text(
              'No MJF data found.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          )
              : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// --- Dynamic Data Section ---
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: mjfData.length,
                itemBuilder: (context, index) {
                  final body = mjfData[index];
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
                              margin: const EdgeInsets.symmetric(
                                  vertical: 6.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: const Color(0xFFf03a17),
                                  width: 1.0,
                                ),
                                borderRadius:
                                BorderRadius.circular(6.0),
                              ),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  /// --- Section Title ---
                                  Container(
                                    width: double.infinity,
                                    padding:
                                    const EdgeInsets.all(8.0),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFf03a17),
                                      borderRadius:
                                      BorderRadius.vertical(
                                        top: Radius.circular(6.0),
                                      ),
                                    ),
                                    child: Text(
                                      postName,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),

                                  /// --- Members List ---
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
                                            vertical: 6.0,
                                            horizontal: 12.0,
                                          ),
                                          child: Text(
                                            '${mIndex + 1}. $fullName',
                                            textAlign:
                                            TextAlign.center,
                                            style:
                                            const TextStyle(
                                              color:
                                              Colors.black87,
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
    );
  }
}
