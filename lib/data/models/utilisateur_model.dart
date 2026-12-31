import 'package:cloud_firestore/cloud_firestore.dart';

class UtilisateurModel {
  final String uid;
  final String email;
  final String role;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UtilisateurModel({
    required this.uid,
    required this.email,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convertir un document Firestore en objet Dart
  factory UtilisateurModel.fromMap(Map<String, dynamic> map) {
    return UtilisateurModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt: (map['updatedAt'] as Timestamp).toDate(),
    );
  }

  // Convertir un objet Dart en données Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}