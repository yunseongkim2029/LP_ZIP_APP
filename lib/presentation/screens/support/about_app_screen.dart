import 'package:flutter/material.dart';
// Import the FAQ detail screen for navigation
import 'package:lp_zip_app/presentation/screens/support/faq_detail_screen.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('(앱이름)에 대해서'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: const Center(
                child: Text('앱에 대한 설명이 여기에 표시됩니다.'),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              '자주 물어보는 질문\nFAQ',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildFaqItem(context, '질문 1'),
            _buildFaqItem(context, '질문 2'),
            _buildFaqItem(context, '질문 3'),
            _buildFaqItem(context, '질문 4'),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqItem(BuildContext context, String question) {
    return ListTile(
      title: Text(question),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FAQDetailScreen(question: question),
          ),
        );
      },
    );
  }
} 