import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/upload/bill_upload_screen.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';

class BillUploadPromptDialog extends StatelessWidget {
  const BillUploadPromptDialog({super.key});

  @override
  Widget build(BuildContext context) {
    // Using AlertDialog for a standard, theme-compliant dialog.
    return AlertDialog(
      // The title includes an icon and text for a richer presentation.
      title: Row(
        children: [
          Icon(Icons.receipt_long_outlined, color: AppTheme.primaryColor, size: 28),
          const SizedBox(width: 16),
          const Expanded(
            child: Text('고지서 등록'),
          ),
        ],
      ),
      // The content provides more details to the user.
      content: const Text(
        '다른 집 가격을 보려면 최신 가스 고지서를 등록해주세요.',
      ),
      // Actions are styled by the theme.
      actions: <Widget>[
        TextButton(
          onPressed: () {
            // Dismiss the dialog.
            Navigator.of(context).pop();
          },
          child: const Text('나중에 하기'),
        ),
        ElevatedButton(
          onPressed: () {
            // Dismiss the dialog and navigate to the upload screen.
            Navigator.of(context).pop();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const BillUploadScreen(),
              ),
            );
          },
          child: const Text('지금 등록하기'),
        ),
      ],
    );
  }
} 