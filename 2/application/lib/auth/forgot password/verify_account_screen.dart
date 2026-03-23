import 'package:application/auth/forgot%20password/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Sign Up/create_password.dart';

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
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) { controller.dispose(); }
    for (var node in _focusNodes) { node.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1. السيستم الموحد للـ Responsive (المعادلة الذهبية)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    final String title = widget.purpose == OTPPurpose.signup ? 'Verify Your Account' : 'Reset Password';
    final String subTitle = widget.purpose == OTPPurpose.signup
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
                          color: const Color(0xFF0E1A34)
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
                  padding: EdgeInsets.symmetric(horizontal: 24 * scaleFactor, vertical: 20 * scaleFactor),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: (isTablet ? 420 : screenWidth) * scaleFactor,
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 24 * scaleFactor, vertical: 40 * scaleFactor),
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
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.verified_user_outlined, size: 75 * scaleFactor, color: const Color(0xFF2563EB)),
                          ),

                          SizedBox(height: 30 * scaleFactor),

                          /// Title
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 22 * scaleFactor,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF0E1A34)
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
                                  fontWeight: FontWeight.w500
                              )
                          ),
                          Text(
                              widget.userContact,
                              style: TextStyle(
                                  fontSize: 14 * scaleFactor,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF0E1A34)
                              )
                          ),

                          SizedBox(height: 32 * scaleFactor),

                          /// --- OTP Row ---
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(6, (index) => _buildOtpBox(index, scaleFactor, isTablet)),
                          ),

                          SizedBox(height: 32 * scaleFactor),

                          /// Verify Button
                          _buildVerifyButton(context, scaleFactor),

                          SizedBox(height: 24 * scaleFactor),

                          /// Resend Code
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                  "Didn't receive code? ",
                                  style: TextStyle(color: const Color(0xFF64748B), fontSize: 13 * scaleFactor)
                              ),
                              TextButton(
                                onPressed: () { /* TODO: Resend Logic */ },
                                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                                child: Text(
                                    'Resend',
                                    style: TextStyle(
                                        color: const Color(0xFF2563EB),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13 * scaleFactor
                                    )
                                ),
                              ),
                            ],
                          ),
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
    return Container(
      width: (isTablet ? 42 : 45) * scale,
      height: (isTablet ? 50 : 54) * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9).withOpacity(0.5),
        borderRadius: BorderRadius.circular(12 * scale),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5 * scale),
      ),
      child: Center(
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 20 * scale,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF0E1A34)
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            FilteringTextInputFormatter.digitsOnly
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
              contentPadding: EdgeInsets.zero
          ),
        ),
      ),
    );
  }

  Widget _buildVerifyButton(BuildContext context, double scale) {
    return InkWell(
      onTap: () {
        if (widget.purpose == OTPPurpose.signup) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const CreatePasswordScreen()));
        } else {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ResetPasswordScreen()));
        }
      },
      child: Container(
        width: double.infinity,
        height: 54 * scale,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF3B82F6)]),
          borderRadius: BorderRadius.circular(14 * scale),
          boxShadow: [
            BoxShadow(
                color: const Color(0xFF2563EB).withOpacity(0.25),
                blurRadius: 15 * scale,
                offset: Offset(0, 6 * scale)
            )
          ],
        ),
        child: Center(
          child: Text(
              'Verify Code',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16 * scale)
          ),
        ),
      ),
    );
  }
}