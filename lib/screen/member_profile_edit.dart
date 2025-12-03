import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'member_profile.dart';
import 'package:path/path.dart' as path;

class EditMemberProfilePage extends StatefulWidget {
  const EditMemberProfilePage({super.key});

  @override
  State<EditMemberProfilePage> createState() => _EditMemberProfilePageState();
}

class _EditMemberProfilePageState extends State<EditMemberProfilePage> {
  String userName = '';
  String email = '';
  String userId = '';
  Map<String, dynamic> profileData = {};
  bool isLoading = true;

  final _formKey = GlobalKey<FormState>();

  // Basic Details
  TextEditingController firstNameController = TextEditingController();
  TextEditingController middleNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  String selectedBloodGroup = '';
  TextEditingController birthDateController = TextEditingController();
  TextEditingController marriageDateController = TextEditingController();
  TextEditingController occupationController = TextEditingController();

  // Office Details
  TextEditingController officeCompanyController = TextEditingController();
  TextEditingController officeAddressController = TextEditingController();
  TextEditingController officeCityController = TextEditingController();
  TextEditingController officePinController = TextEditingController();
  TextEditingController officePhoneController = TextEditingController();
  TextEditingController officeLocationController = TextEditingController();

  // Resident Details
  TextEditingController residentAddressController = TextEditingController();
  TextEditingController residentCityController = TextEditingController();
  TextEditingController residentPinController = TextEditingController();
  TextEditingController residentPhoneController = TextEditingController();
  TextEditingController residentLocationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    print('Edit Member Profile Screen Initialized');
    _loadUserData();
  }

  Future<void> _fetchProfileData() async {
    print('Loaded userId: $userId');

    final response = await http.get(
      Uri.parse('https://morehost.co.in/citizen/native_app/member_details.php?id=$userId'),
    );

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);

      setState(() {
        profileData = jsonResponse;
        isLoading = false;

        // Fill Controllers
        firstNameController.text = profileData['first_name'] ?? '';
        middleNameController.text = profileData['middle_name'] ?? '';
        lastNameController.text = profileData['last_name'] ?? '';
        selectedBloodGroup = profileData['blood_group'] ?? '';
        birthDateController.text = profileData['birth_date'] ?? '';
        marriageDateController.text = profileData['marraige_date'] ?? '';
        occupationController.text = profileData['occupation'] ?? '';

        officeCompanyController.text = profileData['office_address_company'] ?? '';
        officeAddressController.text = profileData['office_address_det'] ?? '';
        officeCityController.text = profileData['office_city'] ?? '';
        officePinController.text = profileData['office_pin'] ?? '';
        officePhoneController.text = profileData['office_phone'] ?? '';
        officeLocationController.text =
        (profileData['loc_ofc'] is List) ? (profileData['loc_ofc'] as List).join(' | ') : '';

        residentAddressController.text = profileData['resident_address'] ?? '';
        residentCityController.text = profileData['resident_city'] ?? '';
        residentPinController.text = profileData['resident_pin'] ?? '';
        residentPhoneController.text = profileData['resident_phone'] ?? '';
        residentLocationController.text =
        (profileData['loc_res'] is List) ? (profileData['loc_res'] as List).join(' | ') : '';
      });
    } else {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Server error while fetching profile')),
      );
    }
  }

  Future<void> _loadUserData() async {
    print('Loading user data...');
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? '';
      email = prefs.getString('email') ?? '';
      userId = prefs.getString('userId') ?? '';
    });
    _fetchProfileData();
  }

  Future<void> saveProfileData() async {
    if (!_formKey.currentState!.validate()) return;

    final url = Uri.parse(
        "https://morehost.co.in/citizen/native_app/member_edit.php?subject=member&action=edit");

    try {
      final response = await http.post(
        url,
        body: {
          'email': email,
          'id': userId,
          'first_name': firstNameController.text.trim(),
          'middle_name': middleNameController.text.trim(),
          'last_name': lastNameController.text.trim(),
          'blood_group': selectedBloodGroup,
          'birth_date': birthDateController.text.trim(),
          'marraige_date': marriageDateController.text.trim(),
          'occupation': occupationController.text.trim(),
          'office_address_company': officeCompanyController.text.trim(),
          'office_address_det': officeAddressController.text.trim(),
          'office_city': officeCityController.text.trim(),
          'office_pin': officePinController.text.trim(),
          'office_phone': officePhoneController.text.trim(),
          'resident_address': residentAddressController.text.trim(),
          'resident_city': residentCityController.text.trim(),
          'resident_pin': residentPinController.text.trim(),
          'resident_phone': residentPhoneController.text.trim(),
          'loc_ofc': officeLocationController.text.trim(),
          'loc_res': residentLocationController.text.trim(),
        },
      );

      final jsonResponse = json.decode(response.body);
      print(jsonResponse);

      if (jsonResponse['status'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(jsonResponse['message'] ?? 'Profile updated successfully')),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MemberProfile()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(jsonResponse['message'] ?? 'Update failed')),
        );
      }
    } catch (e) {
      print("Error saving profile: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Something went wrong. Please try again.')),
      );
    }
  }

  Widget dateField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: () async {
          DateTime? picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime(2100),
          );
          if (picked != null) {
            setState(() {
              controller.text =
              "${picked.day.toString().padLeft(2, '0')} ${_monthName(picked.month)} ${picked.year}";
            });
          }
        },
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0Xff00529c),
          leading: GestureDetector(
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const MemberProfile()),
            ),
            child: const Icon(Icons.arrow_back_outlined, color: Colors.white),
          ),
          title: Text(userName.isNotEmpty ? userName : 'Welcome',
              style: const TextStyle(color: Colors.white, fontSize: 16.0)),
          actions: [
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, Home.id),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Icon(Icons.edit, color: Colors.white),
              ),
            ),
          ],
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sectionTitle("Edit Basic Details"),
                const SizedBox(height: 8),
                customTextField("First Name", firstNameController),
                const SizedBox(height: 12),
                customTextField("Middle Name", middleNameController),
                const SizedBox(height: 12),
                customTextField("Last Name", lastNameController),
                const SizedBox(height: 12),
                dropdownField("Blood Group", selectedBloodGroup, (value) {
                  setState(() => selectedBloodGroup = value!);
                }),
                const SizedBox(height: 12),
                dateField("Birth Date", birthDateController),
                const SizedBox(height: 12),
                dateField("Marriage Date", marriageDateController),
                const SizedBox(height: 12),
                customTextField("Occupation", occupationController),
      
                sectionTitle("Office Details"),
                const SizedBox(height: 8),
                customTextField("Company Details", officeCompanyController),
                const SizedBox(height: 12),
                customTextField("Address (Office)", officeAddressController),
                const SizedBox(height: 12),
                customTextField("City (Office)", officeCityController),
                const SizedBox(height: 12),
                customTextField("Pin (Office)", officePinController, isNumeric: true),
                const SizedBox(height: 12),
                customTextField("Phone (Office)", officePhoneController),
                const SizedBox(height: 12),
                customTextArea("Office Location", officeLocationController),
      
                sectionTitle("Resident Details"),
                const SizedBox(height: 8),
                customTextField("Address (Resident)", residentAddressController),
                const SizedBox(height: 12),
                customTextField("City (Resident)", residentCityController),
                const SizedBox(height: 12),
                customTextField("Pin (Resident)", residentPinController, isNumeric: true),
                const SizedBox(height: 12),
                customTextField("Phone (Resident)", residentPhoneController),
                const SizedBox(height: 12),
                customTextArea("Resident Location", residentLocationController),
      
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: saveProfileData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0Xff00529c),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text('Save Changes',
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Helper Widgets

Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Text(title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  );
}

Widget customTextField(String label, TextEditingController controller,
    {bool isNumeric = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: TextFormField(
      controller: controller,
      keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}

Widget customTextArea(String label, TextEditingController controller) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: TextFormField(
      controller: controller,
      maxLines: 4,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}

Widget dropdownField(String label, String value, Function(String?) onChanged) {
  List<String> bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: bloodGroups.contains(value) ? value : null,
          isExpanded: true,
          items: bloodGroups
              .map((bg) => DropdownMenuItem(value: bg, child: Text(bg)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    ),
  );
}
