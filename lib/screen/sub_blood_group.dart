import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'member_details.dart';

class SubBloodGroup extends StatefulWidget {
  const SubBloodGroup({super.key});

  @override
  State<SubBloodGroup> createState() => _SubBloodGroupState();
}

class _SubBloodGroupState extends State<SubBloodGroup> {
  late Future<List<dynamic>> futBloodGroups;
  List<dynamic> bloodGroupList = [];

  Future<List<dynamic>> getBloodGroups() async {
    bloodGroupList = [];
    final url = Uri.parse('https://morehost.co.in/citizen/native_app/sub_blood_group.php?t=${DateTime.now().millisecondsSinceEpoch}');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body.toString());
        setState(() {
          bloodGroupList = data;
        });
        return bloodGroupList;
      } else {
        throw Exception('Failed to load blood group data');
      }
    } catch (e) {
      debugPrint('❌ Error fetching blood group data: $e');
      return bloodGroupList;
    }
  }

  @override
  void initState() {
    super.initState();
    futBloodGroups = getBloodGroups();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text('Members Blood Group', style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        color: Colors.white,
        child: FutureBuilder<List<dynamic>>(
          future: futBloodGroups,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: SpinKitRotatingCircle(
                  color: Colors.blueAccent,
                  size: 50.0,
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red),
                ),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  'No blood group data found.',
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
              );
            }

            final bloodGroups = snapshot.data!;
            return ListView.builder(
              itemCount: bloodGroups.length,
              itemBuilder: (context, index) {
                final group = bloodGroups[index];
                final String groupName = group['blood_group_name']?.toString() ?? '';
                final List<dynamic> members = group['list_name'] ?? [];

                return Container(
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        color: const Color(0xFFFF0000),
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          groupName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // Member list
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        itemCount: members.length,
                        itemBuilder: (context, nIndex) {
                          final member = members[nIndex];

                          // ✅ Safe parsing
                          final String name = member['name']?.toString() ?? '';
                          final String memId = member['member']?.toString() ?? '';
                          final int numLink = int.tryParse(member['num_link']?.toString() ?? '0') ?? 0;

                          return GestureDetector(
                            onTap: () {
                              if (numLink > 0) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MemberDetails(mem_id: memId),
                                  ),
                                );
                              }
                            },
                            child: Container(
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Color(0XFFdedcdc), width: 1.0),
                                ),
                                color: Colors.white,
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
                              child: Text(
                                name,
                                style: const TextStyle(fontSize: 14.0, color: Colors.black87),
                                textAlign: TextAlign.left,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
