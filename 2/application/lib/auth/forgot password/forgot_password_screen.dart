import 'package:flutter/material.dart';
import 'package:application/auth/forgot%20password/verify_account_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. نظام الـ Responsive الموحد (500 للتابلت / 375 للموبايل)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            /// زر الرجوع العلوي (Back Button)
            Positioned(
              top: 10 * scaleFactor,
              left: 10 * scaleFactor,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 20 * scaleFactor,
                  color: const Color(0xFF0E1A34),
                ),
              ),
            ),

            /// محتوى الصفحة المتمركز في المنتصف
            Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 22 * scaleFactor, vertical: 20 * scaleFactor),
                child: ConstrainedBox(
                  // تحديد عرض الكارت في التابلت ليظل بنفس نسب الموبايل
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 450 * scaleFactor : screenWidth,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20 * scaleFactor,
                      vertical: 35 * scaleFactor,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white, // تم تعديلها للأبيض الصريح ليظهر الظل بوضوح
                      borderRadius: BorderRadius.circular(29 * scaleFactor),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3E3E3E).withOpacity(0.12), // تنعيم الظل قليلاً للتابلت
                          blurRadius: 50 * scaleFactor,
                          spreadRadius: -3,
                          offset: Offset(0, 10 * scaleFactor),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// Logo Area
                        Image.asset(
                          'assets/images/Logo.png',
                          height: 82 * scaleFactor,
                          errorBuilder: (context, error, stackTrace) =>
                              Icon(Icons.lock_reset_rounded, size: 80 * scaleFactor, color: const Color(0xFF3B82F6)),
                        ),

                        SizedBox(height: 30 * scaleFactor),

                        /// Title
                        Text(
                          'Forgot Your Password?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24 * scaleFactor,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0E1A34),
                          ),
                        ),

                        SizedBox(height: 8 * scaleFactor),

                        /// Subtitle
                        Text(
                          "Please enter the email associated with your account.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14 * scaleFactor,
                            color: const Color(0xFF8A94A6),
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: 30 * scaleFactor),

                        /// Email TextField (Custom Styling)
                        _buildEmailField(scaleFactor),

                        SizedBox(height: 24 * scaleFactor),

                        /// Gradient Button (Send Code)
                        _buildSendCodeButton(context, scaleFactor),

                        SizedBox(height: 15 * scaleFactor),

                        /// Back to login link
                        _buildBackToLogin(context, scaleFactor),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSendCode() async {
    final identity = _emailController.text.trim();
    if (identity.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an email or phone number')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://toothlike-intermetatarsal-avah.ngrok-free.dev/api/forget-password/patient'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'identity': identity}),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      if (data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? 'Code sent successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VerifyAccountScreen(
              purpose: OTPPurpose.forgotPassword,
              userContact: identity,
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? 'Failed to send code'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('An error occurred. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// --- ميثود بناء حقل البريد الإلكتروني ---
  Widget _buildEmailField(double scale) {
    return TextField(
      controller: _emailController,
      style: TextStyle(fontSize: 15 * scale),
      decoration: InputDecoration(
        hintText: 'Enter your email',
        hintStyle: TextStyle(
          color: const Color(0xFF8A94A6),
          fontSize: 15 * scale,
        ),
        filled: true,
        fillColor: const Color(0xFFF8FAFF),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 20 * scale,
          vertical: 18 * scale,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12 * scale),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12 * scale),
          borderSide: const BorderSide(color: Color(0xFF3B82F6), width: 2),
        ),
      ),
    );
  }

  /// --- ميثود بناء زر الإرسال ---
  Widget _buildSendCodeButton(BuildContext context, double scale) {
    return GestureDetector(
      onTap: _isLoading ? null : _handleSendCode,
      child: Container(
        width: double.infinity,
        height: 54 * scale,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isLoading
                ? [const Color(0xFF93C5FD), const Color(0xFF60A5FA)]
                : const [Color(0xFF2563EB), Color(0xFF3B82F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14 * scale),
          boxShadow: [
            if (!_isLoading)
              BoxShadow(
                color: const Color(0xFF2563EB).withOpacity(0.25),
                blurRadius: 15 * scale,
                offset: Offset(0, 6 * scale),
              )
          ],
        ),
        child: Center(
          child: _isLoading
              ? SizedBox(
                  height: 24 * scale,
                  width: 24 * scale,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : Text(
                  'Send Code',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16 * scale,
                  ),
                ),
        ),
      ),
    );
  }

  /// --- ميثود العودة لتسجيل الدخول ---
  Widget _buildBackToLogin(BuildContext context, double scale) {
    return InkWell(
      onTap: () => Navigator.pop(context),
      borderRadius: BorderRadius.circular(8 * scale),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8 * scale, horizontal: 12 * scale),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.arrow_back_ios_new_rounded, size: 14 * scale, color: const Color(0xFF3B82F6)),
            SizedBox(width: 8 * scale),
            Text(
              'Back to login',
              style: TextStyle(
                color: const Color(0xFF2563EB),
                fontWeight: FontWeight.w700,
                fontSize: 14 * scale,
              ),
            ),
          ],
        ),
      ),
    );
  }
}