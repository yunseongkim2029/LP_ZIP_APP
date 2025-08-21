import 'package:flutter/material.dart';

// Screen to display FAQ details
class FAQDetailScreen extends StatelessWidget {
  final String question;

  // Constructor requires the question to display
  const FAQDetailScreen({Key? key, required this.question}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Show the question as the title
        title: Text('FAQ Detail'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display the question
            Text(
              question,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            // Placeholder for the answer
            const Text(
              'Answer will be shown here.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
} 