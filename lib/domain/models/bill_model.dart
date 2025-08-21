import 'package:cloud_firestore/cloud_firestore.dart';

class Bill {
  final String? id;
  final String userId;
  final String billingMonth;
  final double totalUsage;
  final double billAmount;
  final String householdType;
  final String imageUrl;
  final String lpgProvider;
  final Timestamp uploadedAt;

  Bill({
    this.id,
    required this.userId,
    required this.billingMonth,
    required this.totalUsage,
    required this.billAmount,
    required this.householdType,
    required this.imageUrl,
    required this.lpgProvider,
    required this.uploadedAt,
  });

  // A method to convert a Bill instance to a map, for writing to Firestore.
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'billingMonth': billingMonth,
      'totalUsage': totalUsage,
      'billAmount': billAmount,
      'householdType': householdType,
      'imageUrl': imageUrl,
      'lpgProvider': lpgProvider,
      'uploadedAt': uploadedAt,
    };
  }
} 