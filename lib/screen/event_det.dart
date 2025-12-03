import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider/carousel_controller.dart';

class EventDet extends StatefulWidget {
  final String eventId;

  const EventDet({super.key, required this.eventId});

  @override
  State<EventDet> createState() => _EventDetState();
}

class _EventDetState extends State<EventDet> {
  late Future<List<dynamic>> futEventImages;
  int activeIndex = 0;
  final controller = CarouselSliderController();

  Future<List<dynamic>> fetchEventImages(String id) async {
    final url = 'https://morehost.co.in/citizen/native_app/event_det.php?id=$id';
    print("Fetching event details from: $url");
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body.toString());
        return data;
      } else {
        throw Exception('Failed to load event details');
      }
    } catch (e) {
      debugPrint('Error: $e');
      return [];
    }
  }

  @override
  void initState() {
    super.initState();
    futEventImages = fetchEventImages(widget.eventId);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white60,
        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0.0,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
          ),
          title: const Text(
            'Event Gallery',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Container(
          color: Colors.black,
          child: Column(
            children: [
              Expanded(
                child: FutureBuilder<List<dynamic>>(
                  future: futEventImages,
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
                          'Error loading images: ${snapshot.error}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(
                        child: Text(
                          'No images found for this event',
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    } else {
                      final List<dynamic> images = snapshot.data!;
      
                      return Stack(
                        children: [
                          /// --- Center image vertically as before ---
                          Center(
                            child: CarouselSlider.builder(
                              carouselController: controller,
                              itemCount: images.length,
                              itemBuilder: (context, index, realIndex) {
                                final imgUrl = images[index]['img_url'] ?? '';
                                final fullUrl =
                                    "https://morehost.co.in/citizen/upload_image/activity/$imgUrl";
                                return buildImage(fullUrl, index);
                              },
                              options: CarouselOptions(
                                viewportFraction: 1.0,
                                height: 400.0,
                                autoPlay: true,
                                enableInfiniteScroll: true,
                                enlargeCenterPage: true,
                                autoPlayInterval: const Duration(seconds: 5),
                                onPageChanged: (index, reason) =>
                                    setState(() => activeIndex = index),
                              ),
                            ),
                          ),
      
                          /// --- ✅ Show "current / total" indicator ---
                          Positioned(
                            bottom: 15,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 12),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.6),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${activeIndex + 1} / ${images.length}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildImage(String urlImage, int index) {
    return Container(
      color: Colors.black,
      alignment: Alignment.center,
      child: Image.network(
        urlImage,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.broken_image,
          size: 80,
          color: Colors.white54,
        ),
      ),
    );
  }
}
