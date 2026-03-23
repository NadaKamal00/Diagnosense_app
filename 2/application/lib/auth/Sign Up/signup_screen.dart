import 'package:flutter/material.dart';
import '../forgot password/verify_account_screen.dart';

class FirstLoginScreen extends StatefulWidget {
  const FirstLoginScreen({super.key});

  @override
  State<FirstLoginScreen> createState() => _FirstLoginScreenState();
}

class _FirstLoginScreenState extends State<FirstLoginScreen> {
  final TextEditingController _inputController = TextEditingController();
  bool _isMessageVisible = false;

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
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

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
                padding: EdgeInsets.symmetric(horizontal: 22 * scaleFactor, vertical: 20 * scaleFactor),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isTablet ? 450 * scaleFactor : screenWidth,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 20 * scaleFactor,
                        vertical: 35 * scaleFactor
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
                          errorBuilder: (context, error, stackTrace) =>
                              Icon(Icons.login_rounded, size: 80 * scaleFactor, color: const Color(0xFF3B82F6)),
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

                        /// رسالة التأكيد الخضراء (Success Message)
                        if (_isMessageVisible) _buildSuccessMessage(scaleFactor),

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
        hintStyle: TextStyle(color: const Color(0xFF8A94A6), fontSize: 15 * scale),
        filled: true,
        fillColor: const Color(0xFFF8FAFF),
        contentPadding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 18 * scale),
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

  /// --- ميثود بناء رسالة النجاح الخضراء ---
  Widget _buildSuccessMessage(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15 * scale),
      margin: EdgeInsets.only(bottom: 20 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFD1FAE5),
        borderRadius: BorderRadius.circular(10 * scale),
        border: Border.all(color: const Color(0xFF10B981).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle_rounded, color: const Color(0xFF059669), size: 22 * scale),
          SizedBox(width: 12 * scale),
          Expanded(
            child: Text(
              "A verification code has been sent. Please check your inbox or SMS.",
              style: TextStyle(
                color: const Color(0xFF065F46),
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
      onTap: () {
        setState(() { _isMessageVisible = true; });

        // تأخير بسيط عشان اليوزر يشوف الرسالة الخضراء وبعدين ينقل
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VerifyAccountScreen(
                purpose: OTPPurpose.signup,
                userContact: _inputController.text,
              ),
            ),
          );
        });
      },
      child: Container(
        width: double.infinity,
        height: 52 * scale,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12 * scale),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2563EB).withOpacity(0.25),
              blurRadius: 12 * scale,
              offset: Offset(0, 5 * scale),
            )
          ],
        ),
        child: Center(
          child: Text(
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