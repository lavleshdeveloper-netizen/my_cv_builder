import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:resume_builder/pages/home_view.dart';
import 'package:resume_builder/pages/otp_verification_view.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/customeBtn.dart';

class LoginWithPhoneView extends StatefulWidget {
  const LoginWithPhoneView({super.key});

  @override
  State<LoginWithPhoneView> createState() => _LoginWithPhoneViewState();
}

class _LoginWithPhoneViewState extends State<LoginWithPhoneView> {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();
  bool _isLoading = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // For storing verification ID
  String verificationId = '';
  // final String _selectedCountryCode = '+1';
  // final List<Map<String, String>> countryCodes = [
  //   {'code': '+1', 'flag': '🇺🇸', 'name': 'United States'},
  //   {'code': '+44', 'flag': '🇬🇧', 'name': 'United Kingdom'},
  //   {'code': '+91', 'flag': '🇮🇳', 'name': 'India'},
  //   {'code': '+86', 'flag': '🇨🇳', 'name': 'China'},
  //   {'code': '+81', 'flag': '🇯🇵', 'name': 'Japan'},
  // ];

  Widget _buildHeaderSection() {
    return Container(
      height: AppSize.height(context: context, fraction: 0.35),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade700,
            Colors.blue.shade500,
            Colors.lightBlue.shade400,
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Stack(
        children: [
          // Background decoration
          Positioned(
            top: 20,
            right: 20,
            child: Icon(
              Icons.phone_iphone_rounded,
              size: 80,
              color: Colors.white.withOpacity(0.2),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 20,
            child: Icon(
              Icons.verified_user_rounded,
              size: 60,
              color: Colors.white.withOpacity(0.2),
            ),
          ),

          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.4,
                height: MediaQuery.of(context).size.height * 0.15,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.phone_android_rounded,
                  size: 60,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Login with Phone',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  'Enter your phone number and we\'ll send you a verification code',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),

          // Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 15,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'invalid-phone-number':
        return 'The phone number is invalid.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'quota-exceeded':
        return 'SMS quota exceeded. Please try again later.';
      case 'user-disabled':
        return 'This user has been disabled.';
      case 'operation-not-allowed':
        return 'Phone sign-in is not enabled. Please contact support.';
      default:
        return 'An error occurred. Please try again.';
    }
  }

  Future<void> _loginWithPhone() async {
    // Get the complete phone number with country code
    debugPrint('heee');
    String completePhoneNumber =
        _phoneController.text.trim();

    // Validation
    if (_phoneController.text.isEmpty) {
      _showErrorDialog('Please enter your phone number');
      return;
    }

    if (_phoneController.text.length < 10) {
      _showErrorDialog('Please enter a valid phone number');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Verify phone number with Firebase
      await _auth.verifyPhoneNumber(
        phoneNumber: completePhoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Auto-sign in on Android devices
          await _auth.signInWithCredential(credential);
          setState(() {
            _isLoading = false;
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePageView()),
          );
        },
        verificationFailed: (FirebaseAuthException e) {
          setState(() {
            _isLoading = false;
          });
          _showErrorDialog(_getErrorMessage(e.code));
        },
        codeSent: (String verificationId, int? resendToken) {
          setState(() {
            _isLoading = false;
            verificationId = verificationId;
          });

          // Navigate to OTP verification screen
          _navigateToOTPVerification(verificationId, completePhoneNumber);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          // Auto-resolution timeout, you can handle this if needed
          setState(() {
            _isLoading = false;
          });
        },
        timeout: const Duration(seconds: 60),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog('An error occurred. Please try again.');
    }
  }

  void _navigateToOTPVerification(String verificationId, String phoneNumber) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OTPVerificationView(
          verificationId: verificationId,
          phoneNumber: phoneNumber,
          onOTPVerified: _verifyOTP,
        ),
      ),
    );
  }

  // Method to verify OTP
  Future<void> _verifyOTP(String smsCode) async {
    try {
      setState(() {
        _isLoading = true;
      });

      // Create a PhoneAuthCredential with the code
      // PhoneAuthCredential credential = PhoneAuthProvider.credential(
      //   verificationId: _verificationId,
      //   smsCode: smsCode,
      // );

      // Sign in the user with the credential
      // UserCredential userCredential = await _auth.signInWithCredential(
      //   credential,
      // );

      setState(() {
        _isLoading = false;
      });

      // Navigate to home screen after successful login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePageView()),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog('Invalid OTP. Please try again.');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header Section
          _buildHeaderSection(),

          // Form Section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Phone Input Section
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _phoneFocusNode.hasFocus
                            ? Colors.green.shade500
                            : Colors.grey[300]!,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Country Code Dropdown
                        // Padding(
                        //   padding: const EdgeInsets.symmetric(horizontal: 16),
                        //   child: Row(
                        //     children: [
                        //       Text('🇺🇸', style: TextStyle(fontSize: 20)),
                        //       const SizedBox(width: 8),
                        //       // Text(
                        //       //   _selectedCountryCode,
                        //       //   style: const TextStyle(
                        //       //     fontSize: 16,
                        //       //     fontWeight: FontWeight.w500,
                        //       //   ),
                        //       // ),
                        //       const SizedBox(width: 4),
                        //       Icon(
                        //         Icons.arrow_drop_down,
                        //         color: Colors.grey[600],
                        //       ),
                        //     ],
                        //   ),
                        // ),

                        // Vertical Divider
                        Container(
                          width: 1,
                          height: 30,
                          color: Colors.grey[300],
                        ),

                        // Phone Number Input
                        Expanded(
                          child: TextField(
                            controller: _phoneController,
                            focusNode: _phoneFocusNode,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Enter your phone number',
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              hintStyle: TextStyle(color: Colors.grey),
                            ),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            onSubmitted: (_) => _loginWithPhone(),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Terms and Conditions
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                        children: const [
                          TextSpan(text: 'By continuing, you agree to our '),
                          TextSpan(
                            text: 'Terms of Service',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Spacer to push button to bottom
                  const Spacer(),
                  _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : Customebtn(
                          btnText: 'Send Verification Code',
                          onpressed: () {
                            _isLoading ? null : _loginWithPhone;
                          },
                        ),

                  // Continue Button
                  // SizedBox(
                  //   width: double.infinity,
                  //   height: 56,
                  //   child: ElevatedButton(
                  //     onPressed: _isLoading ? null : _loginWithPhone,
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Colors.green.shade600,
                  //       foregroundColor: Colors.white,
                  //       elevation: 0,
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(12),
                  //       ),
                  //       padding: const EdgeInsets.symmetric(vertical: 16),
                  //       shadowColor: Colors.green.withOpacity(0.3),
                  //     ),
                  //     child: _isLoading
                  //         ? const SizedBox(
                  //             width: 20,
                  //             height: 20,
                  //             child: CircularProgressIndicator(
                  //               strokeWidth: 2,
                  //               valueColor: AlwaysStoppedAnimation<Color>(
                  //                 Colors.white,
                  //               ),
                  //             ),
                  //           )
                  //         : const Text(
                  //             'Send Verification Code',
                  //             style: TextStyle(
                  //               fontSize: 16,
                  //               fontWeight: FontWeight.w600,
                  //             ),
                  //           ),
                  //   ),
                  // ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    super.dispose();
  }
}
