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

  // المتغيرات الجديدة للتحكم في الرسالة
  bool _showMessage = false;
  bool _isSuccess = false;
  String _messageText = '';

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                      color: Colors.white,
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
                        Image.asset(
                          'assets/images/Logo.png',
                          height: 82 * scaleFactor,
                          errorBuilder:
                              (context, error, stackTrace) => Icon(
                                Icons.lock_reset_rounded,
                                size: 80 * scaleFactor,
                                color: const Color(0xFF3B82F6),
                              ),
                        ),

                        SizedBox(height: 30 * scaleFactor),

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

                        _buildEmailField(scaleFactor),

                        SizedBox(height: 20 * scaleFactor),

                        // استدعاء ويدجت الرسالة هنا
                        _buildStatusMessage(scaleFactor),

                        _buildSendCodeButton(context, scaleFactor),

                        SizedBox(height: 15 * scaleFactor),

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

  /// --- ميثود بناء رسالة الحالة (نفس استايل الكود الأول) ---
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

  Future<void> _handleSendCode() async {
    FocusScope.of(context).unfocus();
    final identity = _emailController.text.trim();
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
      _showMessage = false; // إخفاء الرسالة عند بدء التحميل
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
            (_isSuccess ? 'Code sent successfully' : 'Failed to send code');
      });

      if (_isSuccess) {
        Future.delayed(const Duration(seconds: 1), () {
          if (!mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => VerifyAccountScreen(
                    purpose: OTPPurpose.forgotPassword,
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

  Widget _buildSendCodeButton(BuildContext context, double scale) {
    return GestureDetector(
      onTap: _isLoading ? null : _handleSendCode,
      child: Container(
        width: double.infinity,
        height: 54 * scale,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors:
                _isLoading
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

  Widget _buildBackToLogin(BuildContext context, double scale) {
    return InkWell(
      onTap: () => Navigator.pop(context),
      borderRadius: BorderRadius.circular(8 * scale),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 8 * scale,
          horizontal: 12 * scale,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 14 * scale,
              color: const Color(0xFF3B82F6),
            ),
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
