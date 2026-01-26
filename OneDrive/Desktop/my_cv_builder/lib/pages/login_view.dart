import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:resume_builder/pages/forget_password_view.dart';
import 'package:resume_builder/pages/home_view.dart';
import 'package:resume_builder/pages/signup_test.dart';
import 'package:resume_builder/pages/signup_view.dart';
import 'package:resume_builder/utils/appColors.dart';
import 'package:resume_builder/utils/appSize.dart';
import 'package:resume_builder/utils/ctextfield.dart';
import 'package:resume_builder/utils/customeBtn.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();
  bool _isLoading = false;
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
              child: Column(
                children: [
                  // Header Section
                  _buildHeader(),
                  const SizedBox(height: 40),

                  // Login Form Card
                  _buildLoginForm(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Animation
        SizedBox(
          width: AppSize.width(context: context, fraction: 0.5),
          height: AppSize.height(context: context, fraction: 0.25),
          child: Lottie.asset(
            'assets/animations/login_animation.json',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 20),

        // Welcome Text
        const Text(
          'Welcome Back!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Sign in to continue building your resume',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withValues(alpha: 0.8),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Email Field
          _buildEmailField(),
          const SizedBox(height: 10),

          // Password Field
          _buildPasswordField(),
          const SizedBox(height: 10),

          // Forget Password
          _buildForgetPassword(),
          const SizedBox(height: 30),

          // Login Button
          _buildLoginButton(context: context),
          const SizedBox(height: 20),

          // Divider
          _buildDivider(),
          const SizedBox(height: 20),

          // Phone Login
          // _buildPhoneLogin(),
          // const SizedBox(height: 25),
          _buildSignupLink(),
        ],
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

  Widget _buildForgetPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ForgetpasswordView()),
          );
        },
        child: Text(
          'Forgot Password?',
          style: TextStyle(color: AppColors.blue, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildLoginButton({required BuildContext context}) {
    return _isLoading
        ? const CircularProgressIndicator()
        : Customebtn(
            btnText: 'Sign In',
            onpressed: () {
              if (formkey.currentState!.validate()) {
                _login(context: context);
              }
            },
            btnColor: AppColors.blue,
            // elevation: 4,
          );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey[300])),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OR',
            style: TextStyle(color: Colors.grey[500], fontSize: 14),
          ),
        ),
        Expanded(child: Divider(color: Colors.grey[300])),
      ],
    );
  }

  // Widget _buildPhoneLogin() {
  //   return OutlinedButton.icon(
  //     onPressed: () {
  //       Navigator.push(
  //         context,
  //         MaterialPageRoute(builder: (context) => const LoginWithPhoneView()),
  //       );
  //     },
  //     icon: const Icon(Icons.phone_android_outlined),
  //     label: const Text(
  //       ' Continue with Phone ',
  //       style: TextStyle(fontWeight: FontWeight.w500),
  //     ),
  //     style: OutlinedButton.styleFrom(
  //       foregroundColor: AppColors.blue,
  //       side: BorderSide(color: AppColors.blue),
  //       padding: const EdgeInsets.symmetric(vertical: 12),
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     ),
  //   );
  // }

  Widget _buildSignupLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SignupView()),
            );
          },
          child: Text(
            'Sign up',
            style: TextStyle(
              color: AppColors.blue,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _login({required BuildContext context}) async {
    setState(() {
      _isLoading = true;
    });

    try {
      await auth.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const HomePageView()),
          (Route<dynamic> route) => false, 
        );
      } else {
        debugPrint('Widget is not mounted');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        debugPrint('Widget is not mounted, cannot show SnackBar');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
