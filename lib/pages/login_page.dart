import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'cutting_section_page.dart'; // Import the cutting section page for navigation
import 'floor_manager_page.dart'; // Import the floor manager page for navigation

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLogin = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
                Align(
                  alignment: const AlignmentDirectional(0, -0.61),
                  child: Text(
                    'SMO',
                    style: GoogleFonts.interTight(
                      fontWeight: FontWeight.bold,
                      fontSize: 48,
                      color: const Color(0xFF0C3C78),
                    ),
                  ),
                ),
                Align(
                  alignment: const AlignmentDirectional(0, -0.49),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Text(
                      'Sewing Machine Operation',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: const Color(0xFF555B6E),
                      ),
                    ),
                  ),
                ),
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
                          children: [
                            _buildTextField('Enter Email Address', _emailController, Icons.email_sharp),
                            const SizedBox(height: 16),
                            _buildTextField('Enter Password', _passwordController, Icons.lock, isPassword: true),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: () {
                                _showScreenSelectionDialog(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                minimumSize: const Size(double.infinity, 40),
                              ),
                              child: Text(
                                'Sign In',
                                style: AppTheme.titleSmall(context),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Don\'t have an account?',
                                  style: AppTheme.bodyMedium(context),
                                ),
                                const SizedBox(width: 5),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/signup');
                                  },
                                  child: Text(
                                    'Sign Up',
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF1144BB),
                                    ),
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

  void _showScreenSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Select Your Role'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext); // Close the dialog
                  Navigator.pushNamed(context, '/cuttingSection');
                },
                child: const Text('Cutting Section'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext); // Close the dialog
                  Navigator.pushNamed(context, '/floorManager');
                },
                child: const Text('Floor Manager'),
              ),
            ],
          ),
        );
      },
    );
  }
}
