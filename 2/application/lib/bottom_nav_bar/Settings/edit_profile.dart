import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController(text: "Menna Ahmed");
  final TextEditingController _emailController = TextEditingController(text: "menna@example.com");
  final TextEditingController _phoneController = TextEditingController(text: "01017304431");

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ Scale Factor الموحد
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scaleFactor,
        leadingWidth: (isTablet ? 100 : 70) * scaleFactor,
        leading: Container(
          margin: EdgeInsets.only(left: (isTablet ? 20 : 12) * scaleFactor),
          alignment: Alignment.centerLeft,
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: const Color(0xFF0E1A34),
              size: 20 * scaleFactor,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text(
          'Edit Profile',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.w600,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24 * scaleFactor),
            child: Center(
              child: ConstrainedBox(
                // في التابلت نحدد عرض أقصى للحقول عشان متكونش مفرودة بزيادة
                constraints: BoxConstraints(
                  maxWidth: isTablet ? 450 * scaleFactor : screenWidth,
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 30 * scaleFactor),

                    /// --- 1. Profile Photo Section ---
                    _buildProfileImageHeader(scaleFactor),

                    SizedBox(height: 10 * scaleFactor),
                    Text(
                      "Personal Information",
                      style: TextStyle(
                        fontSize: 16 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0E1A34),
                      ),
                    ),

                    SizedBox(height: 35 * scaleFactor),

                    /// --- 2. Input Fields ---
                    _buildInputSection(
                      scale: scaleFactor,
                      label: "Full Name",
                      controller: _nameController,
                      icon: Icons.person_outline,
                    ),
                    _buildInputSection(
                      scale: scaleFactor,
                      label: "Email",
                      controller: _emailController,
                      icon: Icons.email_outlined,
                    ),
                    _buildInputSection(
                      scale: scaleFactor,
                      label: "Phone number",
                      controller: _phoneController,
                      icon: Icons.phone_outlined,
                    ),

                    SizedBox(height: 25 * scaleFactor),

                    /// --- 3. Action Buttons ---
                    _buildActionButtons(scaleFactor),

                    SizedBox(height: 40 * scaleFactor),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// هيدر الصورة الشخصية المتجاوب
  Widget _buildProfileImageHeader(double scale) {
    return Container(
      width: 100 * scale,
      height: 100 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFEBF1FF),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4 * scale),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10 * scale,
          )
        ],
      ),
      child: Icon(
        Icons.person_rounded,
        size: 50 * scale,
        color: const Color(0xFF3A80F5),
      ),
    );
  }

  /// حقول الإدخال المتجاوبة
  Widget _buildInputSection({
    required double scale,
    required String label,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: const Color(0xFF8A94A6),
              fontWeight: FontWeight.w500,
              fontSize: 14 * scale,
            ),
          ),
          SizedBox(height: 8 * scale),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15 * scale),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15 * scale),
              border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
            ),
            child: TextField(
              controller: controller,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF0E1A34),
                fontSize: 15 * scale,
              ),
              decoration: InputDecoration(
                icon: Icon(icon, color: const Color(0xFF3A80F5), size: 22 * scale),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14 * scale),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// أزرار التحكم المتجاوبة
  Widget _buildActionButtons(double scale) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 52 * scale,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15 * scale),
                border: Border.all(color: const Color(0xFFCDCDCD)),
              ),
              child: Center(
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: const Color(0xFF0E1A34),
                    fontWeight: FontWeight.w500,
                    fontSize: 16 * scale,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 15 * scale),
        Expanded(
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Profile Updated Successfully!")),
              );
            },
            child: Container(
              height: 52 * scale,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(15 * scale),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF3B82F6).withOpacity(0.25),
                    blurRadius: 16 * scale,
                    offset: Offset(0, 6 * scale),
                  )
                ],
              ),
              child: Center(
                child: Text(
                  'Save Changes',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16 * scale,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}