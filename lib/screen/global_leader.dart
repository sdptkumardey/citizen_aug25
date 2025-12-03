import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;
import 'member_details.dart';

class GlobalLeader extends StatefulWidget {
  const GlobalLeader({super.key});

  @override
  State<GlobalLeader> createState() => _GlobalLeaderState();
}

class _GlobalLeaderState extends State<GlobalLeader> {
  List<dynamic> leaders = [];
  bool isLoading = true;

  Future<void> fetchLeaders() async {
    final url =
    Uri.parse('https://morehost.co.in/citizen/native_app/global_leader.php?t=${DateTime.now().millisecondsSinceEpoch}');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          leaders = data;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load leaders');
      }
    } catch (e) {
      debugPrint('Error fetching leaders: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchLeaders();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0XFFc6cedf),
        appBar: AppBar(
          backgroundColor: const Color(0Xff00529c),
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
          ),
          title: const Text(
            'Global & District 322F Leaders',
            style: TextStyle(color: Colors.white, fontSize: 14.0),
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: const AssetImage("images/moroccan-flower.png"),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                const Color(0xAAFFCF01).withOpacity(0.8),
                BlendMode.overlay,
              ),
            ),
          ),
          child: isLoading
              ? const Center(
            child: SpinKitRotatingCircle(
              color: Colors.blueAccent,
              size: 50.0,
            ),
          )
              : leaders.isEmpty
              ? const Center(
            child: Text(
              'No leader data found.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          )
              : SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                /// --- GLOBAL LEADERS SECTION ---
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: leaders.length,
                    itemBuilder: (context, index) {
                      final leader = leaders[index];
                      final name = leader['name'] ?? '';
                      final postArr =
                          leader['member_post_arr'] ?? [];
      
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding:
                            const EdgeInsets.only(top: 10.0, bottom: 5.0),
                            child: Text(
                              name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 18.0,
                              ),
                            ),
                          ),
      
                          /// Show posts under this leader
                          if (postArr.isNotEmpty)
                            ListView.builder(
                              shrinkWrap: true,
                              physics:
                              const NeverScrollableScrollPhysics(),
                              itemCount: postArr.length,
                              itemBuilder: (context, nindex) {
                                final post = postArr[nindex];
                                final postName = post['name'] ?? '';
                                final persons =
                                    post['member_post_person'] ?? [];
      
                                return Container(
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Color(0XFFf03a17),
                                        width: 1.0,
                                      ),
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10.0, horizontal: 12.0),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 5.0),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        postName,
                                        style: const TextStyle(
                                          color: Color(0Xff0066ff),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18.0,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
      
                                      /// List of members for that post
                                      if (persons.isNotEmpty)
                                        ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                          const NeverScrollableScrollPhysics(),
                                          itemCount: persons.length,
                                          itemBuilder:
                                              (context, zindex) {
                                            final person =
                                            persons[zindex];
                                            final fullName =
                                                person['full_name'] ??
                                                    '';
                                            final memberId =
                                                person['member'] ?? '';
                                            final numLink =
                                                person['num_link'] ?? 0;
      
                                            return GestureDetector(
                                              onTap: () {
                                                if (numLink > 0) {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          MemberDetails(
                                                              mem_id:
                                                              memberId),
                                                    ),
                                                  );
                                                }
                                              },
                                              child: Padding(
                                                padding:
                                                const EdgeInsets
                                                    .symmetric(
                                                    vertical: 2.0),
                                                child: Text(
                                                  fullName,
                                                  style:
                                                  const TextStyle(
                                                    color: Colors.black,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                    fontSize: 16.0,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                );
                              },
                            )
                          else
                            const Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 5.0),
                              child: Center(
                                child: Text(
                                  "No members listed under this section.",
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
      
                /// --- DISTRICT GOVERNOR SECTION ---
                Container(
                  color: const Color(0XFF9e0c01),
                  padding: const EdgeInsets.all(10.0),
                  margin:
                  const EdgeInsets.fromLTRB(0, 15.0, 0, 0),
                  child: const Text(
                    'From the Desk of District Governor',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Image.network(
                  'https://morehost.co.in/citizen/images/district-governor-322-25-26.jpg',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image,
                      color: Colors.grey, size: 80),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 15.0, vertical: 10.0),
                  child: const Text(
                    'Dear Members,\nBest wishes to Team Citizen',
                    textAlign: TextAlign.justify,
                  ),
                ),
      
                /// --- CABINET SECRETARY SECTION ---
                Container(
                  color: const Color(0XFF9e0c01),
                  padding: const EdgeInsets.all(10.0),
                  margin:
                  const EdgeInsets.fromLTRB(0, 15.0, 0, 0),
                  child: const Text(
                    'From the Desk of Cabinet Secretary',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Image.network(
                  'https://morehost.co.in/citizen/images/cabinet-secretary-322f-25-26.jpg',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image,
                      color: Colors.grey, size: 80),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 15.0, vertical: 10.0),
                  child: const Text(
                    'Dear Lions Club of Siliguri Citizen,\nBest Wishes to Team Citizen\n',
                    textAlign: TextAlign.justify,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
