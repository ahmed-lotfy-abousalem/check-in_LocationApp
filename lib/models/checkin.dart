import 'package:cloud_firestore/cloud_firestore.dart';

class CheckIn {
  final String id;
  final String title;
  final String note;
  final double latitude;
  final double longitude;
  final String address;
  final DateTime createdAt;

  CheckIn({
    required this.id,
    required this.title,
    required this.note,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.createdAt,
  });

  // Convert CheckIn to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'note': note,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create CheckIn from Firestore document
  factory CheckIn.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return CheckIn(
      id: doc.id,
      title: data['title'] ?? '',
      note: data['note'] ?? '',
      latitude: (data['latitude'] ?? 0.0).toDouble(),
      longitude: (data['longitude'] ?? 0.0).toDouble(),
      address: data['address'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}
