import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;

class SubDff extends StatefulWidget {
  static String id = 'sub_dff';

  const SubDff({super.key});

  @override
  State<SubDff> createState() => _SubDffState();
}

class _SubDffState extends State<SubDff> {
  List<dynamic> dffData = [];
  bool isLoading = true;

  Future<void> fetchDffData() async {
    final url =
    Uri.parse('https://morehost.co.in/citizen/native_app/sub_dff1.php?t=${DateTime.now().millisecondsSinceEpoch}');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          dffData = data;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load DFF data');
      }
    } catch (e) {
      debugPrint('Error fetching DFF data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchDffData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00529C),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'DFF Members',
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
              : dffData.isEmpty
              ? const Center(
            child: Text(
              'No DFF data found.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          )
              : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            //  const SizedBox(height: 20),



              /*

              /// --- Main Title ---
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.black54, width: 1),
                    bottom:
                    BorderSide(color: Colors.black54, width: 1),
                  ),
                ),
                padding:
                const EdgeInsets.symmetric(vertical: 10.0),
                margin: const EdgeInsets.only(top: 10.0),
                child: const Center(
                  child: Text(
                    "PMJF / DFF Members",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
*/












              /// --- Dynamic Data Section ---
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: dffData.length,
                itemBuilder: (context, index) {
                  final body = dffData[index];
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
