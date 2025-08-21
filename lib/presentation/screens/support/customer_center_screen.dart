import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerCenterScreen extends StatefulWidget {
  const CustomerCenterScreen({super.key});

  @override
  State<CustomerCenterScreen> createState() => _CustomerCenterScreenState();
}

class _CustomerCenterScreenState extends State<CustomerCenterScreen> {
  // Controller to get the text input from the user
  final TextEditingController _inquiryController = TextEditingController();

  @override
  void dispose() {
    _inquiryController.dispose();
    super.dispose();
  }

  // Function to send an email using url_launcher
  Future<void> _sendEmail() async {
    final String subject = Uri.encodeComponent('고객센터 문의');
    final String body = Uri.encodeComponent(_inquiryController.text);
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'yunseongkim2029@gmail.com',
      query: 'subject=$subject&body=$body',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      // Show error if email app cannot be opened
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('이메일 앱을 열 수 없습니다.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('고객센터'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '불편하거나 궁금하신 점을 문의해주세요',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // TextField for user inquiry input
            TextField(
              controller: _inquiryController,
              maxLines: 8,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '내용을 입력하세요...',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                // When pressed, send the email with the inquiry content
                onPressed: _sendEmail,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2080E6),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: const Text(
                  '문의하기',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 