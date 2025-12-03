import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;
import 'member_details.dart';

class CharterMembers extends StatefulWidget {
  const CharterMembers({super.key});

  @override
  State<CharterMembers> createState() => _CharterMembersState();
}

class _CharterMembersState extends State<CharterMembers> {
  List<dynamic> members = [];
  bool isLoading = true;

  Future<void> fetchMembers() async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final url = Uri.parse(
        'https://morehost.co.in/citizen/native_app/lead_donour.php?nocache=$timestamp');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          members = data;
          isLoading = false;
        });

        for (var m in data) {
          debugPrint('🖼️ Image URL: ${m['img_url']}');
        }
      } else {
        throw Exception('Failed to load charter members');
      }
    } catch (e) {
      debugPrint('❌ Error fetching charter members: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchMembers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffc6cedf),
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text(
          'Charter Members',
          style: TextStyle(color: Colors.white),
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
        margin: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0),
        child: isLoading
            ? const Center(
          child: SpinKitRotatingCircle(
            color: Colors.blueAccent,
            size: 50.0,
          ),
        )
            : members.isEmpty
            ? const Center(
          child: Text(
            'No charter members found.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        )
            : ListView.builder(
          itemCount: members.length,
          itemBuilder: (context, index) {
            final member = members[index];

            final name = member['full_name'] ?? '';
            final membershipNo =
                member['membership_no']?.toString() ?? '';
            final memberId = member['member']?.toString() ?? '';
            final numLink =
                int.tryParse(member['num_link']?.toString() ?? '0') ??
                    0;

            final rawUrl = member['img_url']?.toString() ?? '';
            final imageUrl = Uri.encodeFull(rawUrl);

            return Column(
              children: [
                if (index == 0)
                  Container(
                    width: double.infinity,
                    color: const Color(0XFFd7a533),
                    padding:
                    const EdgeInsets.symmetric(vertical: 8.0),
                    child: const Text(
                      'Charter Members',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.0,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                GestureDetector(
                  onTap: () {
                    if (numLink > 0 && memberId.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MemberDetails(mem_id: memberId),
                        ),
                      );
                    }
                  },
                  child: Card(
                    elevation: 6,
                    margin: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              // 🖼️ Member Image
                              ClipRRect(
                                borderRadius:
                                BorderRadius.circular(10),
                                child: imageUrl.isNotEmpty
                                    ? Image.network(
                                  imageUrl,
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error,
                                      stackTrace) {
                                    return Container(
                                      height: 100,
                                      width: 100,
                                      color:
                                      Colors.grey.shade200,
                                      child: const Icon(
                                        Icons.person,
                                        color: Colors.grey,
                                        size: 50,
                                      ),
                                    );
                                  },
                                )
                                    : Container(
                                  height: 100,
                                  width: 100,
                                  color: Colors.grey.shade200,
                                  child: const Icon(
                                    Icons.person,
                                    color: Colors.grey,
                                    size: 50,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),

                              // 📋 Member Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0Xff11518a),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "Membership No. : $membershipNo",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Color(0XFFff0000),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
