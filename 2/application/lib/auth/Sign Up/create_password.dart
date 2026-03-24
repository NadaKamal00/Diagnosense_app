import 'package:flutter/material.dart';
import '../login_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CreatePasswordScreen extends StatefulWidget {
  final String resetToken;

  const CreatePasswordScreen({super.key, required this.resetToken});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isNewPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;
  String? _errorMessage;
  bool _isLoading = false;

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
            /// زر الرجوع الموحد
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

            /// الكارت المركزي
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
                      color: Colors.white, // أبيض صريح لإبراز الظل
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
                              Icon(Icons.lock_person_rounded, size: 80 * scaleFactor, color: const Color(0xFF3B82F6)),
                        ),

                        SizedBox(height: 30 * scaleFactor),

                        /// Title
                        Text(
                          'Create Password',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24 * scaleFactor,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0E1A34),
                          ),
                        ),

                        SizedBox(height: 8 * scaleFactor),

                        /// SubTitle
                        Text(
                          "Create a password to log in",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14 * scaleFactor,
                            color: const Color(0xFF8A94A6),
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: 25 * scaleFactor),

                        /// Password Field
                        _buildPasswordField(
                          hint: 'Password',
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

                        /// Error Message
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

                        /// Main Button: Create Password
                        _buildCreateButton(context, scaleFactor),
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

  Future<void> _handleCreatePassword() async {
    // Dismiss keyboard
    FocusScope.of(context).unfocus();

    // CLIENT-SIDE VALIDATION FIRST
    final password = _newPasswordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (password != confirmPassword) {
      setState(() => _errorMessage = "Password confirmation does not match.");
      return;
    }

    if (password.isEmpty || confirmPassword.isEmpty) {
      setState(() => _errorMessage = "Please fill in all fields.");
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.post(
        Uri.parse('https://toothlike-intermetatarsal-avah.ngrok-free.dev/api/reset-password/patient'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'reset_token': widget.resetToken,
          'password': password,
          'password_confirmation': confirmPassword,
        }),
      );

      final data = jsonDecode(response.body);
      
      // Debug print for backend response
      debugPrint("Reset Password Response: ${response.body}");

      if (!mounted) return;

      if (data['success'] == true) {
        // Clear fields
        _newPasswordController.clear();
        _confirmPasswordController.clear();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Password has been reset successfully."),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to LoginScreen and clear stack
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      } else {
        String msg = data['message'] ?? "An error occurred.";
        
        // Extract specific validation messages if 'errors' object exists
        if (data['errors'] != null) {
          if (data['errors'] is Map) {
            final errors = data['errors'] as Map;
            
            // Priority: Explicitly drill down into data -> errors -> password -> [0]
            if (errors.containsKey('password') && errors['password'] is List && (errors['password'] as List).isNotEmpty) {
              msg = (errors['password'] as List).first.toString();
            } else if (errors.isNotEmpty) {
              final firstError = errors.values.first;
              if (firstError is List && firstError.isNotEmpty) {
                msg = firstError.first.toString();
              } else {
                msg = firstError.toString();
              }
            }
          } else if (data['errors'] is String) {
            msg = data['errors'];
          }
        }
        
        setState(() => _errorMessage = msg);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = "Connection error. Please try again.");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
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
        hintStyle: TextStyle(
          color: const Color(0xFF8A94A6),
          fontSize: 15 * scale,
          fontWeight: FontWeight.w400,
        ),
        suffixIcon: IconButton(
          onPressed: onIconPressed,
          icon: Icon(
            isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: const Color(0xFF939393),
            size: 20 * scale,
          ),
        ),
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

  /// --- Create Button Builder ---
  Widget _buildCreateButton(BuildContext context, double scale) {
    return GestureDetector(
      onTap: _isLoading ? null : _handleCreatePassword,
      child: Container(
        width: double.infinity,
        height: 52 * scale,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isLoading
                ? [const Color(0xFF93C5FD), const Color(0xFF60A5FA)]
                : const [Color(0xFF2563EB), Color(0xFF3B82F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12 * scale),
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
                  'Create Password',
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