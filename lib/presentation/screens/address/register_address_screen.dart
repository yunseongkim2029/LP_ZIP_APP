import 'package:flutter/material.dart';
import 'package:lp_zip_app/core/localization/strings.dart';

class RegisterAddressScreen extends StatelessWidget {
  const RegisterAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.of(context).addressRegisterTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: Strings.of(context).addressInputLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Handle address confirmation
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2080E6),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: Text(Strings.of(context).confirm,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 