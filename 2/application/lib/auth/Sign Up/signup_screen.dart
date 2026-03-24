import 'package:application/auth/forgot%20password/verify_account_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FirstLoginScreen extends StatefulWidget {
  const FirstLoginScreen({super.key});

  @override
  State<FirstLoginScreen> createState() => _FirstLoginScreenState();
}

class _FirstLoginScreenState extends State<FirstLoginScreen> {
  final TextEditingController _inputController = TextEditingController();
  bool _isLoading = false;
  bool _showMessage = false;
  bool _isSuccess = false;
  String _messageText = '';

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. نظام الـ Responsive الموحد (500 للتابلت / 375 للموبايل)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor =
        isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            /// زر الرجوع (Back Button)
            Positioned(
              top: 10 * scaleFactor,
              left: 10 * scaleFactor,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: const Color(0xFF0E1A34),
                  size: 20 * scaleFactor,
                ),
              ),
            ),

            /// محتوى الكارت المركزي
            Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: 22 * scaleFactor,
                  vertical: 20 * scaleFactor,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 450 * scaleFactor : screenWidth,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20 * scaleFactor,
                      vertical: 35 * scaleFactor,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white, // أبيض صريح لإظهار الظل
                      borderRadius: BorderRadius.circular(29 * scaleFactor),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3E3E3E).withOpacity(0.12),
                          blurRadius: 50 * scaleFactor,
                          spreadRadius: -3,
                          offset: Offset(0, 10 * scaleFactor),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// Logo
                        Image.asset(
                          'assets/images/Logo.png',
                          height: 82 * scaleFactor,
                          errorBuilder:
                              (context, error, stackTrace) => Icon(
                                Icons.login_rounded,
                                size: 80 * scaleFactor,
                                color: const Color(0xFF3B82F6),
                              ),
                        ),

                        SizedBox(height: 30 * scaleFactor),

                        /// Title
                        Text(
                          'Login to your account',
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
                          "Enter your email or phone number to receive your verification code",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14 * scaleFactor,
                            color: const Color(0xFF8A94A6),
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: 25 * scaleFactor),

                        /// Input Field: Email or Phone
                        _buildInputField(scaleFactor),

                        SizedBox(height: 20 * scaleFactor),

                        /// Status Message
                        _buildStatusMessage(scaleFactor),

                        /// زر الإرسال (Send Code Button)
                        _buildSendButton(context, scaleFactor),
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

  /// --- ميثود بناء حقل الإدخال ---
  Widget _buildInputField(double scale) {
    return TextField(
      controller: _inputController,
      keyboardType: TextInputType.emailAddress,
      style: TextStyle(fontSize: 15 * scale),
      decoration: InputDecoration(
        hintText: "Email or Phone number",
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
          borderSide: const BorderSide(color: Color(0xFFD1D5DB), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12 * scale),
          borderSide: const BorderSide(color: Color(0xFF3B82F6), width: 2),
        ),
      ),
    );
  }

  Future<void> _handleSendCode() async {
    // السطر ده هو اللي بيقفل الكيبورد فوراً عند الضغط
    FocusScope.of(context).unfocus();

    final identity = _inputController.text.trim();
    if (identity.isEmpty) {
      setState(() {
        _showMessage = true;
        _isSuccess = false;
        _messageText = 'Please enter an email or phone number';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _showMessage = false;
    });

    try {
      final response = await http.post(
        Uri.parse(
          'https://toothlike-intermetatarsal-avah.ngrok-free.dev/api/forget-password/patient',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'identity': identity}),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      setState(() {
        _showMessage = true;
        _isSuccess = data['success'] == true;
        _messageText =
            data['message'] ??
            (_isSuccess ? 'Verification code sent.' : 'Verification failed.');
      });

      if (_isSuccess) {
        Future.delayed(const Duration(seconds: 1), () {
          if (!mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => VerifyAccountScreen(
                    purpose: OTPPurpose.signup,
                    userContact: identity,
                  ),
            ),
          );
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _showMessage = true;
        _isSuccess = false;
        _messageText = 'An error occurred. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// --- ميثود بناء رسالة الحالة ---
  Widget _buildStatusMessage(double scale) {
    if (!_showMessage) return const SizedBox.shrink();

    final Color bgColor =
        _isSuccess ? const Color(0xFFD1FAE5) : const Color(0xFFFEE2E2);
    final Color borderColor =
        _isSuccess
            ? const Color(0xFF10B981).withOpacity(0.2)
            : const Color(0xFFEF4444).withOpacity(0.2);
    final Color iconColor =
        _isSuccess ? const Color(0xFF059669) : const Color(0xFFDC2626);
    final Color textColor =
        _isSuccess ? const Color(0xFF065F46) : const Color(0xFF991B1B);
    final IconData iconData =
        _isSuccess ? Icons.check_circle_rounded : Icons.error_rounded;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15 * scale),
      margin: EdgeInsets.only(bottom: 20 * scale),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10 * scale),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(iconData, color: iconColor, size: 22 * scale),
          SizedBox(width: 12 * scale),
          Expanded(
            child: Text(
              _messageText,
              style: TextStyle(
                color: textColor,
                fontSize: 13 * scale,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// --- ميثود بناء زر الإرسال المتدرج ---
  Widget _buildSendButton(BuildContext context, double scale) {
    return GestureDetector(
      onTap: _isLoading ? null : _handleSendCode,
      child: Container(
        width: double.infinity,
        height: 52 * scale,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors:
                _isLoading
                    ? [const Color(0xFF93C5FD), const Color(0xFF60A5FA)]
                    : const [Color(0xFF2563EB), Color(0xFF3B82F6)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12 * scale),
          boxShadow: [
            if (!_isLoading)
              BoxShadow(
                color: const Color(0xFF2563EB).withOpacity(0.25),
                blurRadius: 12 * scale,
                offset: Offset(0, 5 * scale),
              ),
          ],
        ),
        child: Center(
          child:
              _isLoading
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
}
