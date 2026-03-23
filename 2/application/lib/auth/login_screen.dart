import 'package:flutter/material.dart';
import '../bottom_nav_bar/_navigation_menu.dart';
import 'Sign Up/signup_screen.dart';
import 'forgot password/forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isObscured = true;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    // 1. السيستم الموحد للـ Responsive
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAff),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24 * scaleFactor,
                vertical: 20 * scaleFactor,
              ),
              child: ConstrainedBox(
                // تحديد أقصى عرض للكارت في التابلت عشان ميبقاش عريض بزيادة
                constraints: BoxConstraints(
                  maxWidth: (isTablet ? 420 : screenWidth) * scaleFactor,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// --- Login Card ---
                    Container(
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
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.medical_services, size: 70 * scaleFactor, color: const Color(0xFF2563EB)),
                          ),

                          SizedBox(height: 30 * scaleFactor),

                          /// Title
                          Text(
                            'Login to your account',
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
                            "Enter your email to login",
                            style: TextStyle(
                              fontSize: 13 * scaleFactor,
                              color: const Color(0xFF8A94A6),
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(height: 32 * scaleFactor),

                          /// Email Field
                          _buildTextField(
                            hint: 'Email address',
                            controller: _emailController,
                            scaleFactor: scaleFactor,
                            prefixIcon: Icons.email_outlined,
                          ),

                          SizedBox(height: 16 * scaleFactor),

                          /// Password Field
                          _buildTextField(
                            hint: 'Password',
                            controller: _passwordController,
                            isPassword: true,
                            isObscured: _isObscured,
                            scaleFactor: scaleFactor,
                            prefixIcon: Icons.lock_outline,
                            onIconPressed: () => setState(() => _isObscured = !_isObscured),
                          ),

                          /// Remember Me & Forgot Password
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SizedBox(
                                    height: 20 * scaleFactor,
                                    width: 20 * scaleFactor,
                                    child: Checkbox(
                                      value: _rememberMe,
                                      onChanged: (value) => setState(() => _rememberMe = value!),
                                      activeColor: const Color(0xFF2563EB),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4 * scaleFactor)),
                                      side: BorderSide(color: const Color(0xFF94A3B8), width: 1 * scaleFactor),
                                    ),
                                  ),
                                  SizedBox(width: 8 * scaleFactor),
                                  Text(
                                    "Remember Me",
                                    style: TextStyle(
                                      color: const Color(0xFF64748B),
                                      fontSize: 12.5 * scaleFactor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                                  );
                                },
                                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                                child: Text(
                                  "Forgot Password?",
                                  style: TextStyle(
                                    color: const Color(0xFF2563EB),
                                    fontSize: 12.5 * scaleFactor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 24 * scaleFactor),

                          /// Login Button
                          _buildLoginButton(context, scaleFactor),

                          SizedBox(height: 24 * scaleFactor),

                          /// Sign Up Text
                          Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Text(
                                "Don’t have an Account? ",
                                style: TextStyle(
                                  color: const Color(0xFF64748B),
                                  fontSize: 13 * scaleFactor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const FirstLoginScreen()),
                                  );
                                },
                                child: Text(
                                  "Sign up",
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
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ميثود زر تسجيل الدخول لضمان التناسق
  Widget _buildLoginButton(BuildContext context, double scale) {
    return InkWell(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const NavigationMenu()),
        );
      },
      child: Container(
        width: double.infinity,
        height: 54 * scale,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(14 * scale),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2563EB).withOpacity(0.25),
              blurRadius: 15 * scale,
              offset: Offset(0, 6 * scale),
            )
          ],
        ),
        child: Center(
          child: Text(
            'Login',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16 * scale,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }

  // ميثود حقول الإدخال المحسنة
  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    required double scaleFactor,
    required IconData prefixIcon,
    bool isPassword = false,
    bool? isObscured,
    VoidCallback? onIconPressed,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? (isObscured ?? true) : false,
      style: TextStyle(fontSize: 15 * scaleFactor, fontWeight: FontWeight.w600),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: const Color(0xFF94A3B8),
          fontSize: 14 * scaleFactor,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: Icon(prefixIcon, color: const Color(0xFF94A3B8), size: 20 * scaleFactor),
        suffixIcon: isPassword
            ? IconButton(
          onPressed: onIconPressed,
          icon: Icon(
            isObscured! ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: const Color(0xFF94A3B8),
            size: 20 * scaleFactor,
          ),
        )
            : null,
        filled: true,
        fillColor: const Color(0xFFF1F5F9).withOpacity(0.5),
        contentPadding: EdgeInsets.symmetric(vertical: 18 * scaleFactor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14 * scaleFactor),
          borderSide: BorderSide(color: const Color(0xFFE2E8F0), width: 1 * scaleFactor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14 * scaleFactor),
          borderSide: BorderSide(color: const Color(0xFF2563EB), width: 1.5 * scaleFactor),
        ),
      ),
    );
  }
}