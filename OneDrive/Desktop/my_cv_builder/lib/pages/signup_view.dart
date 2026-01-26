import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:resume_builder/pages/home_view.dart';
import 'package:resume_builder/pages/login_view.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/ctextfield.dart';
import 'package:resume_builder/utils/customeBtn.dart';
import 'package:resume_builder/utils/sign_up_services.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  var nameController = TextEditingController();
  var mobileNumberController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formkey = GlobalKey<FormState>();
  bool loading = false;
  bool _obscurePassword = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Form(
              key: formkey,
              child: Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(
                        width: AppSize.width(context: context, fraction: 0.5),
                        height: AppSize.height(
                          context: context,
                          fraction: 0.25,
                        ),
                        child: Lottie.asset(
                          'assets/animations/sign_up_animation.json',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Sign up to create your smart resume',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      _buildSignUpForm(),
                    ],
                  ),
                  Positioned(
                    left: 15,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Email',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        CustomeTextfield(
          controller: emailController,
          hintText: 'Enter your email',
          labelText: 'Enter your email',
          textInputType: TextInputType.emailAddress,
          prefixIcon: Icon(Icons.email_outlined),
          filled: true,
          fillColor: Colors.grey[50],
          borderColor: Colors.grey[300]!,
          validator: (value) {
            if (value!.isEmpty) {
              return 'Please enter your email';
            } else if (!RegExp(
              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
            ).hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Name',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        CustomeTextfield(
          textInputType: TextInputType.name,
          hintText: 'Enter your name',
          labelText: 'Enter your name',
          controller: nameController,
          validator: (value) {
            if (value!.isEmpty) {
              return 'Please enter the name';
            } else {
              return null;
            }
          },
        ),
      ],
    );
  }

  Widget _buildNumberField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mobile Number',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        CustomeTextfield(
          textInputType: TextInputType.number,
          hintText: 'Enter your number',
          labelText: 'Enter your number',
          controller: mobileNumberController,
          validator: (value) {
            if (value!.isEmpty) {
              return 'Enter the mobile number';
            } else {
              return null;
            }
          },
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        CustomeTextfield(
          controller: passwordController,
          hintText: 'Enter your password',
          labelText: 'Enter your password',
          textInputType: TextInputType.visiblePassword,
          obscureText: _obscurePassword,
          // prefixIcon: Icon(Icons.lock_outline),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: Colors.grey[600],
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
          filled: true,
          fillColor: Colors.grey[50],
          borderColor: Colors.grey[300]!,
          validator: (value) {
            if (value!.isEmpty) {
              return 'Please enter your password';
            } else if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSignUpForm() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        spacing: 10,
        children: [
          _buildNameField(),
          _buildEmailField(),
          _buildPasswordField(),
          _buildNumberField(),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: _buildSingUpBTN(),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: _buildAlreadyAccount(),
          ),
        ],
      ),
    );
  }

  Widget _buildAlreadyAccount() {
    return Row(
      children: [
        Text('Already have an account'),
        InkWell(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginView()),
            );
          },
          child: Text(
            ' Login',
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildSingUpBTN() {
    return loading
        ? CircularProgressIndicator()
        : Customebtn(
            btnText: 'Sign Up',
            onpressed: () {
              if (formkey.currentState!.validate()) {
                setState(() {
                  loading = true;
                });
                try {
                  var userName = nameController.text.trim();
                  var userNumber = mobileNumberController.text.trim();
                  var userEmail = emailController.text.trim();
                  var userPassword = passwordController.text.trim();

                  FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                        email: userEmail,
                        password: userPassword,
                      )
                      .then(
                        (value) => {
                          signUpUser(
                            userName,
                            userNumber,
                            userEmail,
                            userPassword,
                          ),
                        },
                      )
                      .then((value) {
                        if (mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HomePageView(),
                            ),
                          );
                        }
                      });
                } catch (e) {
                  debugPrint('Error during sign up : $e');
                  if (mounted) {
                    setState(() {
                      loading = false;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Sign up failed: $e')),
                    );
                  }
                }
              }
            },
          );
  }
}
