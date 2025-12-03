import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';

class MeetingPage extends StatefulWidget {
  static const String id = 'meeting'; // ✅ Add this line
  const MeetingPage({super.key});

  @override
  State<MeetingPage> createState() => _MeetingPageState();
}

class _MeetingPageState extends State<MeetingPage> {
  List<dynamic> meetingList = [];
  bool isLoading = true;

  Future<void> fetchMeetings() async {
    final url = Uri.parse('https://morehost.co.in/citizen/native_app/meeting.php?t=${DateTime.now().millisecondsSinceEpoch}');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          meetingList = data;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load meeting data');
      }
    } catch (e) {
      debugPrint('Error fetching meetings: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchMeetings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text(
          'Meeting Information',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: fetchMeetings,
        child: isLoading
            ? const Center(
          child: SpinKitCircle(
            color: Color(0xff00529c),
            size: 50.0,
          ),
        )
            : meetingList.isEmpty
            ? const Center(
          child: Text(
            'No meeting data found.',
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),
        )
            : ListView.builder(
          itemCount: meetingList.length,
          itemBuilder: (context, index) {
            final item = meetingList[index];
            final title = item['title'] ?? '';
            final eventDate = item['event_date'] ?? '';
            final type = (item['type'] ?? '').toString().toLowerCase();
            final imageUrl = item['banner_url'] != null &&
                item['banner_url'].toString().isNotEmpty
                ? 'https://morehost.co.in/citizen/upload_image/activity/${item['banner_url']}'
                : '';

            Icon leadingIcon;
            if (type == 'past') {
              leadingIcon = const Icon(Icons.check_circle,
                  color: Colors.red, size: 18);
            } else if (type == 'upcoming') {
              leadingIcon = const Icon(Icons.schedule,
                  color: Colors.green, size: 18);
            } else {
              leadingIcon = const Icon(Icons.event,
                  color: Colors.blueGrey, size: 18);
            }

            return Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Title ---
                  Padding(
                    padding:
                    const EdgeInsets.fromLTRB(10, 10, 10, 4),
                    child: Text(
                      title,
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0Xff46504b),
                      ),
                    ),
                  ),

                  // --- Date and Status ---
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10.0),
                    child: Row(
                      children: [
                        leadingIcon,
                        const SizedBox(width: 6),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: 'Date: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              TextSpan(
                                text: eventDate,
                                style: const TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // --- View Button (if image exists) ---
                  if (imageUrl.isNotEmpty)
                    Padding(
                      padding:
                      const EdgeInsets.fromLTRB(10, 8, 10, 0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => _ImageViewerPage(
                                imageUrl: imageUrl,
                                title: title,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xffffbe57),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 2,
                                offset: const Offset(1, 1),
                              )
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.remove_red_eye,
                                  color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text(
                                "View",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  // --- Divider ---
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Divider(
                      thickness: 1,
                      color: Colors.grey.shade400,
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

/// ✅ In-page image viewer — white back button & perfectly center-aligned image
class _ImageViewerPage extends StatelessWidget {
  final String imageUrl;
  final String title;

  const _ImageViewerPage({required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_outlined, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.broken_image,
                    color: Colors.white54,
                    size: 80,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
