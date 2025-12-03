import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'home.dart';

class ContactIssue extends StatefulWidget {
  const ContactIssue({super.key});

  @override
  State<ContactIssue> createState() => _ContactIssueState();
}

class _ContactIssueState extends State<ContactIssue> {
  final String phone = '918101282803';
  final String email = 'sdptkumardey@gmail.com';
  final String name = 'Sudipta Kumar Dey';

  // 📞 Call
  void _makePhoneCall() async {
    final Uri url = Uri.parse('tel:$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  // 💬 SMS
  void _sendSMS() async {
    final Uri url = Uri.parse('sms:$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  // 📧 Email
  void _sendEmail() async {
    const String gmailPackage = 'com.google.android.gm';
    const String gmailComposeActivity = 'com.google.android.gm.ComposeActivityGmail';
    final String subject = Uri.encodeComponent('Technical Support');
    final String body = Uri.encodeComponent('Hi Sudipta,\n\nI need help with...');

    // 1️⃣ Try launching Gmail app directly
    final Uri gmailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=$subject&body=$body',
    );

    try {
      final bool launched = await launchUrl(
        gmailUri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        // 2️⃣ Force Gmail package if needed (Android only)
        await launchUrl(
          Uri.parse('googlemail://co?to=$email&subject=$subject&body=$body'),
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      // 3️⃣ Fallback to Gmail web if all fails
      final Uri webUri = Uri.parse(
          'https://mail.google.com/mail/?view=cm&fs=1&to=$email&su=$subject');
      if (await canLaunchUrl(webUri)) {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open Gmail. Please open it manually.'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }



  // 💚 WhatsApp
  void _openWhatsApp() async {
    final String message = Uri.encodeComponent("Hello Sudipta, I need support.");
    final Uri url = Uri.parse("https://wa.me/$phone?text=$message");

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('WhatsApp is not installed on your device.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFc6cedf),
      appBar: AppBar(
        backgroundColor: const Color(0Xff00529c),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context), // go back
          child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
        ),
        title: const Text('Report Us', style: TextStyle(color: Colors.white)),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Home()),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(Icons.home, color: Colors.white),
            ),
          ),
        ],
      ),
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.all(20),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person_pin, size: 80, color: Color(0xff00529c)),
                const SizedBox(height: 10),
                const Text(
                  'Developed & Maintained By',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 5),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff00529c),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.call, color: Colors.black54),
                    const SizedBox(width: 10),
                    Text(phone, style: const TextStyle(fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.email, color: Colors.black54),
                    const SizedBox(width: 10),
                    Text(email, style: const TextStyle(fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 30),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _makePhoneCall,
                      icon: const Icon(Icons.call, color: Colors.white),
                      label: const Text('Call', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _openWhatsApp,
                      icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.white),
                      label: const Text('WhatsApp', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _sendSMS,
                      icon: const Icon(Icons.sms, color: Colors.white),
                      label: const Text('SMS', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _sendEmail,
                      icon: const Icon(Icons.email, color: Colors.white),
                      label: const Text('Email', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
