import 'package:flutter/material.dart';
import '../login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isNewPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;
  String? _errorMessage;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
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
                  size: 20 * scaleFactor,
                  color: const Color(0xFF0E1A34),
                ),
              ),
            ),

            /// --- المحتوى المتمركز (The Card) ---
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
                      vertical: 35 * scaleFactor,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white, // أبيض صريح لإبراز قوة الظل
                      borderRadius: BorderRadius.circular(29 * scaleFactor),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF3E3E3E).withOpacity(0.15),
                          blurRadius: 53.7 * scaleFactor,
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
                              Icon(Icons.refresh_rounded, size: 80 * scaleFactor, color: const Color(0xFF3B82F6)),
                        ),

                        SizedBox(height: 30 * scaleFactor),

                        /// Title
                        Text(
                          'Reset Password',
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
                          "Your new password must be different from previously used passwords.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14 * scaleFactor,
                            color: const Color(0xFF8A94A6),
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: 25 * scaleFactor),

                        /// New Password Field
                        _buildPasswordField(
                          hint: 'New Password',
                          controller: _newPasswordController,
                          isObscured: _isNewPasswordObscured,
                          scale: scaleFactor,
                          onIconPressed: () => setState(() => _isNewPasswordObscured = !_isNewPasswordObscured),
                        ),

                        SizedBox(height: 12 * scaleFactor),

                        /// Confirm Password Field
                        _buildPasswordField(
                          hint: 'Confirm Password',
                          controller: _confirmPasswordController,
                          isObscured: _isConfirmPasswordObscured,
                          scale: scaleFactor,
                          onIconPressed: () => setState(() => _isConfirmPasswordObscured = !_isConfirmPasswordObscured),
                        ),

                        /// Error Message (if exists)
                        if (_errorMessage != null)
                          Padding(
                            padding: EdgeInsets.only(top: 15 * scaleFactor),
                            child: Text(
                              _errorMessage!,
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontSize: 13 * scaleFactor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                        SizedBox(height: 30 * scaleFactor),

                        /// Main Button: Reset Password
                        _buildResetButton(context, scaleFactor),

                        SizedBox(height: 12 * scaleFactor),

                        /// Outline Button: Cancel
                        _buildCancelButton(context, scaleFactor),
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

  /// --- Password Field Builder ---
  Widget _buildPasswordField({
    required String hint,
    required TextEditingController controller,
    required bool isObscured,
    required double scale,
    required VoidCallback onIconPressed,
  }) {
    return TextField(
      controller: controller,
      obscureText: isObscured,
      style: TextStyle(fontSize: 15 * scale),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: const Color(0xFF8A94A6), fontSize: 15 * scale),
        suffixIcon: IconButton(
          onPressed: onIconPressed,
          icon: Icon(
            isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: const Color(0xFF939393),
            size: 20 * scale,
          ),
        ),
        filled: true,
        fillColor: const Color(0xFFF8FAFF), // خلفية خفيفة للحقل ليميزه عن الكارت الأبيض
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

  /// --- Reset Button Builder ---
  Widget _buildResetButton(BuildContext context, double scale) {
    return GestureDetector(
      onTap: () {
        if (_newPasswordController.text.isEmpty) {
          setState(() => _errorMessage = "Please enter a new password");
        } else if (_newPasswordController.text != _confirmPasswordController.text) {
          setState(() => _errorMessage = "Passwords do not match");
        } else {
          // Success Logic
          Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
        }
      },
      child: Container(
        width: double.infinity,
        height: 52 * scale,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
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
            'Reset Password',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16 * scale),
          ),
        ),
      ),
    );
  }

  /// --- Cancel Button Builder ---
  Widget _buildCancelButton(BuildContext context, double scale) {
    return OutlinedButton(
      onPressed: () => Navigator.pop(context),
      style: OutlinedButton.styleFrom(
        minimumSize: Size(double.infinity, 52 * scale),
        side: const BorderSide(color: Color(0xFFD1D5DB), width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12 * scale)),
      ),
      child: Text(
        'Cancel',
        style: TextStyle(color: const Color(0xFF4B5563), fontWeight: FontWeight.w600, fontSize: 15 * scale),
      ),
    );
  }
}