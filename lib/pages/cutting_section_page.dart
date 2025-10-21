import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'floor_manager_page.dart'; // Still need this import if you want to navigate back to it from somewhere else

class CuttingSectionPage extends StatefulWidget {
  const CuttingSectionPage({super.key});

  @override
  State<CuttingSectionPage> createState() => _CuttingSectionPageState();
}

class _CuttingSectionPageState extends State<CuttingSectionPage> {
  final TextEditingController _qrIdController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  String? _selectedType;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void dispose() {
    _qrIdController.dispose();
    _sizeController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: AppTheme.primaryBackground,
        appBar: AppBar(
          backgroundColor: const Color(0xFFEBEAF3),
          automaticallyImplyLeading: true,
          title: Text(
            'Cutting Section',
            style: GoogleFonts.interTight(
              color: const Color(0xFF2316A3),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevation: 2,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: double.infinity,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.secondaryBackground,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: AppTheme.primaryColor.withOpacity(0.6),
                      offset: const Offset(0, 2),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      _buildTextField(
                        'QR ID',
                        _qrIdController,
                        Icons.qr_code_scanner,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: _selectedType,
                        hint: const Text('Type'),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppTheme.secondaryBackground,
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppTheme.primaryText, width: 1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: AppTheme.primaryText, width: 1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Type 1', child: Text('Type 1')),
                          DropdownMenuItem(value: 'Type 2', child: Text('Type 2')),
                          DropdownMenuItem(value: 'Type 3', child: Text('Type 3')),
                        ],
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedType = newValue;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        'Size',
                        _sizeController,
                        Icons.format_size,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        'Quantity',
                        _quantityController,
                        Icons.add_shopping_cart,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'SUBMIT',
                                  style: AppTheme.titleSmall(context),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: ElevatedButton(
                                onPressed: () {
                                  _qrIdController.clear();
                                  _sizeController.clear();
                                  _quantityController.clear();
                                  setState(() {
                                    _selectedType = null;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.alternate,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'RESET',
                                  style: AppTheme.titleSmall(context).copyWith(
                                    color: AppTheme.secondaryText,
                                  ),
                                ),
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
        ),
      ),
    );
  }

  Widget _buildTextField(String hintText, TextEditingController controller, IconData icon) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        prefixIcon: Icon(icon, color: const Color(0xFF2818B8)),
        filled: true,
        fillColor: AppTheme.secondaryBackground,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppTheme.primaryText, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0x00000000), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      ),
      style: AppTheme.bodyMedium(context),
    );
  }
}
