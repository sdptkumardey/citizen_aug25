import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:http/http.dart' as http;

class DeceasedMember extends StatefulWidget {
  const DeceasedMember({super.key});

  @override
  State<DeceasedMember> createState() => _DeceasedMemberState();
}

class _DeceasedMemberState extends State<DeceasedMember> {
  List<Map<String, dynamic>> members = [];
  bool isLoading = true;
  bool hasError = false;

  Future<void> fetchDeceasedMembers() async {
    try {
      final response = await http.get(
        Uri.parse('https://morehost.co.in/citizen/native_app/deceased_member.php'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is List) {
          // ✅ Flatten nested lists and remove empty ones
          final flatList = <Map<String, dynamic>>[];

          for (var e in data) {
            if (e is Map<String, dynamic>) {
              flatList.add(e);
            } else if (e is List) {
              // handle inner list of maps
              for (var inner in e) {
                if (inner is Map<String, dynamic>) flatList.add(inner);
              }
            }
          }

          setState(() {
            members = flatList;
            isLoading = false;
          });
        } else {
          setState(() {
            members = [];
            hasError = true;
            isLoading = false;
          });
        }
      } else {
        setState(() {
          hasError = true;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('❌ Error fetching data: $e');
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchDeceasedMembers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC6CEDF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00529C),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text(
          'Deceased Members',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/moroccan-flower.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: isLoading
            ? const Center(
          child: SpinKitRotatingCircle(
            color: Colors.blueAccent,
            size: 50.0,
          ),
        )
            : hasError
            ? const Center(
          child: Text(
            'Failed to load data. Please try again later.',
            style: TextStyle(fontSize: 16, color: Colors.redAccent),
          ),
        )
            : members.isEmpty
            ? const Center(
          child: Text(
            'No deceased members found.',
            style:
            TextStyle(fontSize: 16, color: Colors.black54),
          ),
        )
            : ListView.builder(
          itemCount: members.length,
          itemBuilder: (context, index) {
            final item = members[index];

            final imageUrl = (item['img_url'] ?? '').toString();
            final postName = (item['post_name'] ?? '').toString();
            final fullName = (item['full_name'] ?? '').toString();

            return Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Color(0xFFF03A17),
                    width: 1.0,
                  ),
                ),
              ),
              margin:
              const EdgeInsets.symmetric(vertical: 5.0),
              padding: const EdgeInsets.fromLTRB(
                  5.0, 0, 5.0, 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Member Image
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                        5.0, 0, 10.0, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFFC6CEDF),
                        ),
                      ),
                      child: imageUrl.isNotEmpty
                          ? Image.network(
                        imageUrl,
                        height: 85.0,
                        width: 85.0,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            size: 85,
                            color: Colors.grey,
                          );
                        },
                      )
                          : const Icon(
                        Icons.person,
                        size: 85,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  // Member Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          postName,
                          style: const TextStyle(
                            color: Color(0xFFFF0000),
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          fullName,
                          style: const TextStyle(
                            color: Color(0xFF2252A8),
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
