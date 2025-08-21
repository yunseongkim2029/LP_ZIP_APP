import 'package:flutter/material.dart';
import 'package:lp_zip_app/services/firestore_service.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  List<Map<String, dynamic>> _users = [];
  List<Map<String, dynamic>> _priceHistory = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchAll();
  }

  // Fetch all users and price history
  Future<void> _fetchAll() async {
    setState(() => _loading = true);
    final users = await _firestoreService.getAllUsers();
    final priceHistory = await _firestoreService.getAllPriceHistory();
    setState(() {
      _users = users;
      _priceHistory = priceHistory;
      _loading = false;
    });
  }

  // Show a dialog to edit user info
  void _editUserDialog(Map<String, dynamic> user) {
    final TextEditingController nameController = TextEditingController(text: user['name'] ?? '');
    final TextEditingController emailController = TextEditingController(text: user['email'] ?? '');
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit User: ${user['id']}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                await _firestoreService.updateUser(user['id'], {
                  'name': nameController.text,
                  'email': emailController.text,
                });
                Navigator.pop(context);
                _fetchAll();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // Show a dialog to edit price history entry
  void _editPriceHistoryDialog(Map<String, dynamic> entry) {
    final TextEditingController yearController = TextEditingController(text: entry['year']?.toString() ?? '');
    final TextEditingController monthController = TextEditingController(text: entry['month']?.toString() ?? '');
    final TextEditingController companyController = TextEditingController(text: entry['company'] ?? '');
    final TextEditingController priceController = TextEditingController(text: entry['price']?.toString() ?? '');
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Price History: ${entry['id']}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: yearController,
                decoration: const InputDecoration(labelText: 'Year'),
              ),
              TextField(
                controller: monthController,
                decoration: const InputDecoration(labelText: 'Month'),
              ),
              TextField(
                controller: companyController,
                decoration: const InputDecoration(labelText: 'Company'),
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                await _firestoreService.updatePriceHistory(entry['id'], {
                  'year': yearController.text,
                  'month': monthController.text,
                  'company': companyController.text,
                  'price': double.tryParse(priceController.text) ?? 0,
                });
                Navigator.pop(context);
                _fetchAll();
              },
              child: const Text('Save'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () async {
                await _firestoreService.deletePriceHistory(entry['id']);
                Navigator.pop(context);
                _fetchAll();
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use a transparent AppBar for a modern look
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Transparent AppBar
        elevation: 0,
        title: const Text('Admin Panel'),
        centerTitle: true,
      ),
      // Use animated gradient background for consistency
      body: AnimatedGradientBackground(
        child: Padding(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + kToolbarHeight),
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Users Section
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text('Users', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              ),
                              ..._users.map((user) => ListTile(
                                    title: Text(user['name'] ?? 'No Name'),
                                    subtitle: Text(user['email'] ?? 'No Email'),
                                    trailing: const Icon(Icons.edit),
                                    onTap: () => _editUserDialog(user),
                                  )),
                            ],
                          ),
                        ),
                      ),
                      // Price History Section
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text('Price History', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              ),
                              ..._priceHistory.map((entry) => ListTile(
                                    title: Text('${entry['year']}년 ${entry['month']}월'),
                                    subtitle: Text('${entry['company']} - ₩${entry['price']}'),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit),
                                          onPressed: () => _editPriceHistoryDialog(entry),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          onPressed: () async {
                                            await _firestoreService.deletePriceHistory(entry['id']);
                                            _fetchAll();
                                          },
                                        ),
                                      ],
                                    ),
                                  )),
                            ],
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
} 