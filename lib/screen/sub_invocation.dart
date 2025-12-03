import 'package:flutter/material.dart';

class SubInvocation extends StatefulWidget {
  const SubInvocation({super.key});

  @override
  State<SubInvocation> createState() => _SubInvocationState();
}

class _SubInvocationState extends State<SubInvocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context); // Direct back navigation
          },
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text(
          'Invocation',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          // 🔵 Background Image
          Opacity(
            opacity: 1,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("images/invocation1_cleanup.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 🔵 Foreground Content
          SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // English Heading
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "God's Blessing",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0XFF19058c),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // English Text
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "LET there be harmony in your thoughts.\n"
                                "LET there be harmony in your gatherings.\n"
                                "LET there be harmony in your brains and minds.\n"
                                "LET there be harmony in your mutual help.\n"
                                "BE you all mutually co-operative in service.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 22.0),

                  // Hindi Heading
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "परमेश्वर का आशीर्वाद",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0XFF19058c),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Hindi Text
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "तुम्हारे विचारों में समानता हो,\n"
                                "तुम्हारी सभाओं में सामंजस्य हो,\n"
                                "तुम्हारे मन और चित साथ साथ हो,\n"
                                "तुम्हारे पारस्परिक सहयोग में सामंजस्य हो,\n"
                                "तुम सब परस्पर सेवाभाव से सहयोगी बने रहो।",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
