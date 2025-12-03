import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'member_login.dart';
import 'forgotPassword.dart';

class MemberRegister extends StatefulWidget {
  const MemberRegister({super.key});

  @override
  State<MemberRegister> createState() => _MemberRegisterState();
}

class _MemberRegisterState extends State<MemberRegister> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _reenterPasswordController =
  TextEditingController();

  bool _obscurePassword = true;
  bool _obscureRePassword = true;
  int _currentStage = 1; // 1 = Email, 2 = OTP, 3 = Reset Password
  String emailId = '';
  String otp2 = '';
  bool _isLoading = false;
  bool _isOtpLoading = false;
  List<TextEditingController> _otpControllers =
  List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 35.0),
                Image.asset(
                  'images/member-register.png',
                  height: 250.0,
                ),
                const SizedBox(height: 20.0),
                const Text(
                  'Member Registration',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30.0,
                      color: Color(0xFF00529C)),
                ),
                const Text(
                  'Register using your registered email ID',
                  style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 16.0,
                      color: Color(0XFF616d87)),
                ),

                /// STAGE 1 - Email Verification
                if (_currentStage == 1) ...[
                  const SizedBox(height: 20.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Registered Email ID',
                        labelStyle: TextStyle(color: Color(0xFF00529C)),
                        enabledBorder: UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Color(0xFF00529C), width: 2.0),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Color(0xFFd7a533), width: 2.0),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25.0),
                  _isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                    width: 300.0,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final email = _emailController.text.trim();
                        if (email.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                              Text("Email ID cannot be empty."),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        setState(() => _isLoading = true);
                        try {
                          final response = await http.post(
                            Uri.parse(
                                'https://morehost.co.in/citizen/native_app/register_chk.php?subject=register&action=chk'),
                            body: {'email': email},
                          );

                          if (response.statusCode == 200) {
                            final data = json.decode(response.body);
                            if (data['status'] == true) {
                              emailId = email;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(data['message']),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              setState(() => _currentStage = 2);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(data['message'] ??
                                      'Failed to verify email.'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Server Error. Please try again later."),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Error: $e"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } finally {
                          setState(() => _isLoading = false);
                        }
                      },
                      icon:
                      const Icon(Icons.login, color: Colors.white),
                      label: const Text(
                        'Submit',
                        style: TextStyle(
                            color: Colors.white, fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00529C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],

                /// STAGE 2 - OTP Verification
                if (_currentStage == 2) ...[
                  const SizedBox(height: 10.0),
                  const Text(
                    'Enter the 4-digit OTP sent to your email',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                        color: Color(0XFF00529C)),
                  ),
                  const SizedBox(height: 25.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      return Container(
                        width: 50,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: TextField(
                          controller: _otpControllers[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: "",
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: Color(0xFF00529C)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                  color: Color(0xFFd7a533), width: 2),
                            ),
                          ),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          onChanged: (value) {
                            if (value.length == 1 && index < 3) {
                              FocusScope.of(context).nextFocus();
                            }
                          },
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 25.0),
                  _isOtpLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                    width: 300.0,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        String otp =
                        _otpControllers.map((c) => c.text).join();
                        if (otp.length != 4) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                              Text("Please enter the 4-digit OTP."),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }

                        setState(() => _isOtpLoading = true);
                        try {
                          final response = await http.post(
                            Uri.parse(
                                'https://morehost.co.in/citizen/native_app/register_otp.php?subject=register&action=otp'),
                            body: {
                              'email': emailId,
                              'otp': otp,
                            },
                          );

                          if (response.statusCode == 200) {
                            final data = json.decode(response.body);
                            if (data['status'] == true) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(data['message']),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              setState(() {
                                _currentStage = 3;
                                otp2 = otp;
                              });
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(data['message'] ??
                                      'Invalid OTP.'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Server error. Please try again later."),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Error: $e"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } finally {
                          setState(() => _isOtpLoading = false);
                        }
                      },
                      icon:
                      const Icon(Icons.verified, color: Colors.white),
                      label: const Text(
                        'Verify OTP',
                        style: TextStyle(
                            color: Colors.white, fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00529C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],

                /// STAGE 3 - Reset Password
                if (_currentStage == 3) ...[
                  const SizedBox(height: 25.0),
                  const Text(
                    'Reset your password to continue',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                        color: Color(0XFF00529C)),
                  ),
                  const SizedBox(height: 25.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Enter Password',
                        labelStyle:
                        const TextStyle(color: Color(0xFF00529C)),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Color(0xFF00529C), width: 2.0),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Color(0xFFd7a533), width: 2.0),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () => setState(() =>
                          _obscurePassword = !_obscurePassword),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: TextField(
                      controller: _reenterPasswordController,
                      obscureText: _obscureRePassword,
                      decoration: InputDecoration(
                        labelText: 'Re-enter Password',
                        labelStyle:
                        const TextStyle(color: Color(0xFF00529C)),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Color(0xFF00529C), width: 2.0),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Color(0xFFd7a533), width: 2.0),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureRePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () => setState(() =>
                          _obscureRePassword = !_obscureRePassword),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25.0),
                  _isLoading
                      ? const CircularProgressIndicator()
                      : SizedBox(
                    width: 300.0,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        String password =
                        _passwordController.text.trim();
                        String confirmPassword =
                        _reenterPasswordController.text.trim();

                        if (password.isEmpty ||
                            confirmPassword.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "Password fields cannot be empty")),
                          );
                          return;
                        }

                        if (password.length < 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "Password must be at least 6 characters long")),
                          );
                          return;
                        }

                        if (password != confirmPassword) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content:
                                Text("Passwords do not match")),
                          );
                          return;
                        }

                        setState(() => _isLoading = true);
                        try {
                          final response = await http.post(
                            Uri.parse(
                                'https://morehost.co.in/citizen/native_app/register_password.php?subject=register&action=password'),
                            body: {
                              'email': emailId,
                              'otp': otp2,
                              'password': password,
                            },
                          );

                          final data = jsonDecode(response.body);
                          if (data['status'] == true) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Password reset successful. Logging in...")),
                            );
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                  const MemberLogin()),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(data['message'] ??
                                      "Failed to reset password")),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "An error occurred. Please try again.")),
                          );
                        } finally {
                          setState(() => _isLoading = false);
                        }
                      },
                      icon: const Icon(Icons.save, color: Colors.white),
                      label: const Text(
                        'Save',
                        style: TextStyle(
                            color: Colors.white, fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00529C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
