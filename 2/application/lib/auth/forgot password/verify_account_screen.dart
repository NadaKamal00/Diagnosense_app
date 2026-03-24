import 'package:application/auth/forgot%20password/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Sign Up/create_password.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

enum OTPPurpose { signup, forgotPassword }

class VerifyAccountScreen extends StatefulWidget {
  final OTPPurpose purpose;
  final String userContact;

  const VerifyAccountScreen({
    super.key,
    required this.purpose,
    required this.userContact,
  });

  @override
  State<VerifyAccountScreen> createState() => _VerifyAccountScreenState();
}

class _VerifyAccountScreenState extends State<VerifyAccountScreen> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  bool _isLoading = false;
  bool _hasAttempted = false;
  bool _isSuccess = false;
  String _message = '';
  bool _isResending = false;

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. السيستم الموحد للـ Responsive (المعادلة الذهبية)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor =
        isTablet ? (screenWidth / 500) : (screenWidth / 375);

    final String title =
        widget.purpose == OTPPurpose.signup
            ? 'Verify Your Account'
            : 'Reset Password';
    final String subTitle =
        widget.purpose == OTPPurpose.signup
            ? "Please enter the code to verify your account"
            : "Please enter the 6 digit code sent to";

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAff),
      body: SafeArea(
        child: Stack(
          children: [
            /// زر الرجوع (بنفس الستايل الموحد لصفحات الـ Auth)
            Positioned(
              top: 10 * scaleFactor,
              left: 10 * scaleFactor,
              child: ClipOval(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Padding(
                      padding: EdgeInsets.all(8 * scaleFactor),
                      child: Icon(
                        Icons.arrow_back_ios,
                        size: 20 * scaleFactor,
                        color: const Color(0xFF0E1A34),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            /// الكارت الأبيض
            Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24 * scaleFactor,
                    vertical: 20 * scaleFactor,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: (isTablet ? 420 : screenWidth) * scaleFactor,
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24 * scaleFactor,
                        vertical: 40 * scaleFactor,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28 * scaleFactor),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF3E3E3E).withOpacity(0.08),
                            blurRadius: 40 * scaleFactor,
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
                            height: 80 * scaleFactor,
                            errorBuilder:
                                (context, error, stackTrace) => Icon(
                                  Icons.verified_user_outlined,
                                  size: 75 * scaleFactor,
                                  color: const Color(0xFF2563EB),
                                ),
                          ),

                          SizedBox(height: 30 * scaleFactor),

                          /// Title
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22 * scaleFactor,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF0E1A34),
                            ),
                          ),

                          SizedBox(height: 8 * scaleFactor),

                          /// Subtitle
                          Text(
                            subTitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13 * scaleFactor,
                              color: const Color(0xFF64748B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            widget.userContact,
                            style: TextStyle(
                              fontSize: 14 * scaleFactor,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF0E1A34),
                            ),
                          ),

                          SizedBox(height: 32 * scaleFactor),

                          /// --- OTP Row ---
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(
                              6,
                              (index) =>
                                  _buildOtpBox(index, scaleFactor, isTablet),
                            ),
                          ),

                          SizedBox(height: _hasAttempted ? 16 * scaleFactor : 32 * scaleFactor),

                          if (_hasAttempted) ...[
                            Text(
                              _message,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: _isSuccess ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                                fontSize: 13 * scaleFactor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (!_isSuccess) ...[
                              SizedBox(height: 8 * scaleFactor),
                              InkWell(
                                onTap: _isResending ? null : _handleResendOTP,
                                child: _isResending
                                    ? SizedBox(
                                        height: 12 * scaleFactor,
                                        width: 12 * scaleFactor,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Color(0xFF2563EB),
                                        ),
                                      )
                                    : Text(
                                        'resend code',
                                        style: TextStyle(
                                          color: const Color(0xFF2563EB),
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13 * scaleFactor,
                                          decoration: TextDecoration.underline,
                                          decorationColor: const Color(0xFF2563EB),
                                        ),
                                      ),
                              ),
                            ],
                            SizedBox(height: 16 * scaleFactor),
                          ],

                          /// Verify Button
                          _buildVerifyButton(context, scaleFactor),

                          /// Resend Code
                          if (!_hasAttempted && !_isLoading) ...[
                            SizedBox(height: 24 * scaleFactor),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Didn't receive code? ",
                                  style: TextStyle(
                                    color: const Color(0xFF64748B),
                                    fontSize: 13 * scaleFactor,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _isResending ? null : _handleResendOTP,
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                  ),
                                  child: _isResending
                                      ? SizedBox(
                                          height: 12 * scaleFactor,
                                          width: 12 * scaleFactor,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Color(0xFF2563EB),
                                          ),
                                        )
                                      : Text(
                                          'Resend',
                                          style: TextStyle(
                                            color: const Color(0xFF2563EB),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 13 * scaleFactor,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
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

  Widget _buildOtpBox(int index, double scale, bool isTablet) {
    final Color borderColor = _hasAttempted
        ? (_isSuccess ? const Color(0xFF10B981) : const Color(0xFFEF4444))
        : const Color(0xFFE2E8F0);

    return Container(
      width: (isTablet ? 42 : 45) * scale,
      height: (isTablet ? 50 : 54) * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9).withOpacity(0.5),
        borderRadius: BorderRadius.circular(12 * scale),
        border: Border.all(color: borderColor, width: 1.5 * scale),
      ),
      child: Center(
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20 * scale,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF0E1A34),
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            FilteringTextInputFormatter.digitsOnly,
          ],
          onChanged: (value) {
            if (value.isNotEmpty) {
              if (index < 5) {
                _focusNodes[index + 1].requestFocus();
              } else {
                _focusNodes[index].unfocus();
              }
            } else if (value.isEmpty && index > 0) {
              // الرجوع للخلف عند المسح
              _focusNodes[index - 1].requestFocus();
            }
          },
          decoration: const InputDecoration(
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }

  Future<void> _verifyOtp() async {
    FocusScope.of(context).unfocus();
    
    final fullOtpCode = _controllers.map((c) => c.text).join();
    if (fullOtpCode.isEmpty) return;

    setState(() {
      _isLoading = true;
      _hasAttempted = false;
    });

    try {
      // Determine endpoint based on purpose
      final endpoint = widget.purpose == OTPPurpose.signup
          ? 'https://toothlike-intermetatarsal-avah.ngrok-free.dev/api/verify-email/patient'
          : 'https://toothlike-intermetatarsal-avah.ngrok-free.dev/api/verify-otp/patient';

      final response = await http.post(
        Uri.parse(endpoint),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          // The backend might expect 'identity' or 'email' depending on the scenario
          'email': widget.userContact,
          'identity': widget.userContact,
          'otp': fullOtpCode,
        }),
      );

      final data = jsonDecode(response.body);
      final resetToken = data['data']?['reset_token'] ?? data['reset_token'] ?? '';
      
      debugPrint("OTP Verification Response: ${response.body}");

      if (!mounted) return;

      setState(() {
        _hasAttempted = true;
        _isSuccess = data['success'] == true;
        if (_isSuccess) {
          _message = data['message'] ?? 'Account verified successfully!';
        } else {
          _message = data['message'] ?? 'Invalid OTP code. Please try again.';
          
          // Drill down into errors if present
          if (data['errors'] != null) {
            if (data['errors'] is Map) {
              final errors = data['errors'] as Map;
              if (errors.isNotEmpty) {
                final firstErr = errors.values.first;
                _message = firstErr is List ? firstErr.first.toString() : firstErr.toString();
              }
            } else if (data['errors'] is String) {
              _message = data['errors'];
            }
          }
        }
      });

      if (_isSuccess) {
        Future.delayed(const Duration(seconds: 1), () {
          if (!mounted) return;
          if (widget.purpose == OTPPurpose.signup) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CreatePasswordScreen(resetToken: resetToken)));
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (context) => ResetPasswordScreen(resetToken: resetToken)));
          }
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasAttempted = true;
        _isSuccess = false;
        _message = 'An error occurred. Please try again.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleResendOTP() async {
    setState(() {
      _isResending = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://toothlike-intermetatarsal-avah.ngrok-free.dev/api/resend-otp/patient?identity=${widget.userContact}'),
        headers: {'Content-Type': 'application/json'},
      );

      final data = jsonDecode(response.body);

      if (!mounted) return;

      if (data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? 'OTP resent successfully.'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? 'Failed to resend OTP.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('An error occurred while resending. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  Widget _buildVerifyButton(BuildContext context, double scale) {
    return InkWell(
      onTap: _isLoading ? null : _verifyOtp,
      child: Container(
        width: double.infinity,
        height: 54 * scale,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isLoading
                ? [const Color(0xFF93C5FD), const Color(0xFF60A5FA)]
                : const [Color(0xFF2563EB), Color(0xFF3B82F6)],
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
                  'Verify Code',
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
