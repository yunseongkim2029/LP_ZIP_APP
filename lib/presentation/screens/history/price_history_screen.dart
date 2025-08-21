import 'package:flutter/material.dart';

class PriceHistoryScreen extends StatefulWidget {
  const PriceHistoryScreen({super.key});

  @override
  _PriceHistoryScreenState createState() => _PriceHistoryScreenState();
}

class _PriceHistoryScreenState extends State<PriceHistoryScreen> {
  String _selectedYear = '2025';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('급등 내역'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildPriceListHeader(),
            const Divider(),
            Expanded(child: _buildPriceList()),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2080E6),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: const Text('확인', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('(주소 또는 이름)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        DropdownButton<String>(
          value: _selectedYear,
          onChanged: (String? newValue) {
            setState(() {
              _selectedYear = newValue!;
            });
          },
          items: <String>['2025', '2024', '2023']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPriceListHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 50), // For alignment with month
        Text('LPG 회사', style: TextStyle(color: Colors.grey)),
        Text('단가', style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildPriceList() {
    final months = List.generate(12, (index) => '${index + 1}월');
    return ListView.builder(
      itemCount: months.length,
      itemBuilder: (context, index) {
        // Placeholder data
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 50, child: Text(months[index], style: const TextStyle(fontWeight: FontWeight.bold))),
              const Text('LPG 회사 이름'),
              const Text('₩1,234'),
            ],
          ),
        );
      },
    );
  }
} 