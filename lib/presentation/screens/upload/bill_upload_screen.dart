import 'package:flutter/material.dart';
import 'package:lp_zip_app/services/firestore_service.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';
import 'package:lp_zip_app/core/localization/strings.dart';

class BillUploadScreen extends StatefulWidget {
  const BillUploadScreen({super.key});

  @override
  State<BillUploadScreen> createState() => _BillUploadScreenState();
}

class _BillUploadScreenState extends State<BillUploadScreen> {
  // Create a global key that uniquely identifies the Form widget
  // and allows validation of the form.
  final _formKey = GlobalKey<FormState>();

  // Create controllers for each text field
  final _billingMonthController = TextEditingController();
  final _totalUsageController = TextEditingController();
  final _billAmountController = TextEditingController();
  final _householdTypeController = TextEditingController();
  final _lpgProviderController = TextEditingController();

  final FirestoreService _firestoreService = FirestoreService();
  bool _isLoading = false;

  @override
  void dispose() {
    // Clean up the controllers when the widget is disposed.
    _billingMonthController.dispose();
    _totalUsageController.dispose();
    _billAmountController.dispose();
    _householdTypeController.dispose();
    _lpgProviderController.dispose();
    super.dispose();
  }

  Future<void> _submitBill() async {
    // Validate returns true if the form is valid, or false otherwise.
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        await _firestoreService.uploadBill(
          billingMonth: _billingMonthController.text,
          totalUsage: double.parse(_totalUsageController.text),
          billAmount: double.parse(_billAmountController.text),
          householdType: _householdTypeController.text,
          lpgProvider: _lpgProviderController.text,
          imageUrl: 'https://placeholder.com/image.jpg', // Placeholder
        );

        // Show a success message and pop the screen
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('고지서가 성공적으로 등록되었습니다.'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        // Show an error message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('등록 실패: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Remove the default AppBar for a more modern look
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Make AppBar transparent
        elevation: 0,
        foregroundColor: Colors.white, // Ensure contrast over gradient
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(Strings.of(context).billUploadTitle, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      // Use animated gradient background for consistency
      body: AnimatedGradientBackground(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
              child: GlassCard(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        // Title
                        Text(
                          Strings.of(context).billEnterInfo,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        // Bill month field
                        _buildTextFormField(
                          controller: _billingMonthController,
                          labelText: Strings.of(context).billBillingMonth,
                        ),
                        const SizedBox(height: 16),
                        // Total usage field
                        _buildTextFormField(
                          controller: _totalUsageController,
                          labelText: Strings.of(context).billTotalUsage,
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        // Bill amount field
                        _buildTextFormField(
                          controller: _billAmountController,
                          labelText: Strings.of(context).billAmount,
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        // Household type field
                        _buildTextFormField(
                          controller: _householdTypeController,
                          labelText: Strings.of(context).billHouseholdType,
                        ),
                        const SizedBox(height: 16),
                        // LPG provider field
                        _buildTextFormField(
                          controller: _lpgProviderController,
                          labelText: Strings.of(context).billProvider,
                        ),
                        const SizedBox(height: 32),
                        // Submit button with consistent style
                        ElevatedButton(
                          onPressed: _isLoading ? null : _submitBill,
                          style: AppTheme.primaryButtonStyle,
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                )
                              : Text(Strings.of(context).billUploadButton),
                        ),
                        const SizedBox(height: 12),
                        TextButton.icon(
                          onPressed: () {
                            // Return to the previous screen (Home) without importing HomeScreen
                            Navigator.of(context).pop();
                          },
                          icon: const Icon(Icons.home_outlined, color: Colors.white),
                          label: Text(Strings.of(context).backToHome, style: const TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextFormField _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 2.0),
        ),
      ),
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return '$labelText 항목을 입력해주세요.';
        }
        if (keyboardType == TextInputType.number) {
          if (double.tryParse(value) == null) {
            return '유효한 숫자를 입력해주세요.';
          }
        }
        return null;
      },
    );
  }
} 