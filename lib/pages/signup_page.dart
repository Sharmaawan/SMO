import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _userNameController.dispose();
    _emailController.dispose();
    _mobileNumberController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppTheme.primaryBackground,
        body: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/BG.jpg'),
              ),
            ),
            child: Stack(
              children: [
                // Top "Go Back" button
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40, left: 16),
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.pop(context); // This will take you back to the previous screen
                      },
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF2316A3)),
                      label: Text(
                        'Go Back',
                        style: GoogleFonts.interTight(
                          color: const Color(0xFF2316A3),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                // Main content card
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.85,
                      constraints: const BoxConstraints(maxWidth: 400),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryBackground,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 10,
                            color: AppTheme.secondaryText.withOpacity(0.4),
                            offset: const Offset(0, 4),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Signup Header
                            Text(
                              'Signup',
                              style: GoogleFonts.interTight(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF0C3C78),
                              ),
                            ),
                            Text(
                              'Fill in Your Details',
                              style: AppTheme.bodyMedium(context).copyWith(
                                color: AppTheme.secondaryText,
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Text Fields
                            _buildTextField('Full Name', _fullNameController, Icons.person),
                            const SizedBox(height: 16),
                            _buildTextField('Enter Your User Name', _userNameController, Icons.account_circle_outlined),
                            const SizedBox(height: 16),
                            _buildTextField('Enter Your E-mail address', _emailController, Icons.email),
                            const SizedBox(height: 16),
                            _buildTextField('Enter Your Mobile Number', _mobileNumberController, Icons.phone),
                            const SizedBox(height: 16),
                            _buildTextField('New Password', _passwordController, Icons.lock, isPassword: true),
                            const SizedBox(height: 16),
                            _buildTextField('Confirm Password', _confirmPasswordController, Icons.lock, isPassword: true),
                            const SizedBox(height: 24),
                            // Sign Up Button
                            ElevatedButton(
                              onPressed: () {
                                // TODO: Implement your signup logic here
                                // Navigate to the cutting section on success
                                Navigator.pushNamed(context, '/cuttingSection');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                minimumSize: const Size(double.infinity, 40),
                              ),
                              child: Text(
                                'Sign Up',
                                style: AppTheme.titleSmall(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hintText, TextEditingController controller, IconData icon, {bool isPassword = false}) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        hintStyle: AppTheme.bodyMedium(context).copyWith(
          color: AppTheme.secondaryText,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF1144BB),
        ),
        suffixIcon: isPassword ? const Icon(Icons.remove_red_eye_sharp) : null,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppTheme.primaryText, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0x00000000), width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.error, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.error, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      style: AppTheme.bodyMedium(context),
    );
  }
}
