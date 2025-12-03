import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'event_det.dart';

class CitizenEventPage extends StatefulWidget {
  static const String id = 'event_page'; // ✅ Add this line
  const CitizenEventPage({super.key});

  @override
  State<CitizenEventPage> createState() => _CitizenEventPageState();
}

class _CitizenEventPageState extends State<CitizenEventPage> {
  late Future<List<dynamic>> futEventList;

  Future<List<dynamic>> fetchEvents() async {
    final url = Uri.parse('https://morehost.co.in/citizen/native_app/event.php?t=${DateTime.now().millisecondsSinceEpoch}');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body.toString());
        return data;
      } else {
        throw Exception('Failed to load events');
      }
    } catch (e) {
      debugPrint('Error fetching events: $e');
      return [];
    }
  }

  @override
  void initState() {
    super.initState();
    futEventList = fetchEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white60,
      appBar: AppBar(
        backgroundColor: const Color(0xff00529c),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text(
          'Event',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            futEventList = fetchEvents();
          });
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3.0),
          color: Colors.white,
          child: FutureBuilder<List<dynamic>>(
            future: futEventList,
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
                  child: Text('Error: ${snapshot.error}'),
                );
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text('No events available'),
                );
              } else {
                final events = snapshot.data!;
                return ListView.builder(
                  itemCount: events.length,
                  itemBuilder: (context, index) {
                    final item = events[index];
                    final title = item['title'] ?? '';
                    final bannerUrl = item['banner_url'] ?? '';
                    final id = item['id'] ?? '';

                    return GestureDetector(
                      onTap: () {
                       // debugPrint('Clicked Event ID: $id');
                        // You can navigate to details page here if needed
                        // Navigator.push(context, MaterialPageRoute(builder: (_) => EventDetails(id: id)));
                        final id = item['id'].toString();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EventDet(eventId: id),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.all(3.0),
                        padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 6.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: const Border(
                            bottom: BorderSide(color: Color(0xFFdedcdc), width: 1.0),
                          ),
                          color: const Color(0xFFFFCF01),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (bannerUrl.isNotEmpty)
                              Image.network(
                                "https://morehost.co.in/citizen/upload_image/activity/$bannerUrl",
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                              ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10.0),
                              child: Text(
                                title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
