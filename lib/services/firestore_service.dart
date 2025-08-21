import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lp_zip_app/domain/models/bill_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Upload a new bill to Firestore
  Future<void> uploadBill({
    required String billingMonth,
    required double totalUsage,
    required double billAmount,
    required String householdType,
    required String imageUrl,
    required String lpgProvider,
  }) async {
    // Get the current user
    final User? user = _auth.currentUser;
    if (user == null) {
      throw Exception("No user is currently signed in.");
    }

    // Create a new Bill object
    final Bill newBill = Bill(
      userId: user.uid,
      billingMonth: billingMonth,
      totalUsage: totalUsage,
      billAmount: billAmount,
      householdType: householdType,
      imageUrl: imageUrl, // This will need to be a real URL from Firebase Storage later
      lpgProvider: lpgProvider,
      uploadedAt: Timestamp.now(),
    );

    // Add the bill to the 'bills' collection
    await _db.collection('bills').add(newBill.toMap());
  }

  // Get all users from the 'users' collection
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final snapshot = await _db.collection('users').get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();
  }

  // Update user info in the 'users' collection
  Future<void> updateUser(String userId, Map<String, dynamic> newData) async {
    await _db.collection('users').doc(userId).update(newData);
  }

  // Get all price history entries
  Future<List<Map<String, dynamic>>> getAllPriceHistory() async {
    final snapshot = await _db.collection('price_history').get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return data;
    }).toList();
  }

  // Update a price history entry
  Future<void> updatePriceHistory(String id, Map<String, dynamic> newData) async {
    await _db.collection('price_history').doc(id).update(newData);
  }

  // Delete a price history entry
  Future<void> deletePriceHistory(String id) async {
    await _db.collection('price_history').doc(id).delete();
  }
} 