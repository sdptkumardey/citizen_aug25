import 'package:flutter/material.dart';

class SubPeacePrayer extends StatefulWidget {
  const SubPeacePrayer({super.key});

  @override
  State<SubPeacePrayer> createState() => _SubPeacePrayerState();
}

class _SubPeacePrayerState extends State<SubPeacePrayer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text(
          'Peace Prayer',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          // 🌿 Background Image
          Opacity(
            opacity: 1,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("images/peace1_cleanup3-new.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 🕊️ Prayer Text Content
          SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // English Title
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "PRAYER",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0XFF19058c),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // English Prayer
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "May the sky and atmosphere be peaceful\n"
                                "May earth and water be peaceful\n"
                                "May Medical Herbs and plants be peaceful\n"
                                "May all the learned persons and\n"
                                "God himself be peaceful\n"
                                "May all objects be peaceful\n"
                                "May peace itself be peaceful\n"
                                "May that peace come unto us and\n"
                                "Unto all people of the World",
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

                  const SizedBox(height: 20.0),

                  // Hindi Title
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "शान्ति प्रार्थना",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0XFF19058c),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Hindi Prayer
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: const Center(
                      child: Wrap(
                        children: [
                          Text(
                            "शान्त हो आकाश, सारा अन्तरिक्ष शान्त हो,\n"
                                "शान्त हो अपनी धरा, जलधारा सारी शान्त हो।\n"
                                "शान्त हो औषधियां सभी, हो वनस्पतियां शान्त हो ।\n"
                                "देवगण सब शान्त हो, हो शान्त ब्रहम भी स्वयं |\n"
                                "शान्ति भी हो शान्त, प्राणि मात्र सारे शान्त हो।\n"
                                "शान्ति का उद्घोष हो, और विश्व सारा शान्त हो।",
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
