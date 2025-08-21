import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';

class AccountInfoScreen extends StatefulWidget {
  const AccountInfoScreen({super.key});

  @override
  _AccountInfoScreenState createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  final _usernameController = TextEditingController();
  final _userInfoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // In a real app, you would fetch and set the initial user data here.
    _usernameController.text = 'HappyUser123'; // Placeholder
    _userInfoController.text = 'Loves to find the best LPG prices!'; // Placeholder
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _userInfoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('계정 정보'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Text(
              '닉네임',
              style: textTheme.titleMedium?.copyWith(color: AppTheme.secondaryTextColor),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                hintText: '닉네임을 입력하세요',
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '기본 정보 (선택)',
              style: textTheme.titleMedium?.copyWith(color: AppTheme.secondaryTextColor),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _userInfoController,
              decoration: const InputDecoration(
                hintText: '자신을 간단히 소개해주세요',
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // In a real app, save the info here.
                Navigator.of(context).pop();
              },
              child: const Text('저장하기'),
            ),
          ],
        ),
      ),
    );
  }
} 