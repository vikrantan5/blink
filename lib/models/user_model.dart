class UserModel {
  final String uid;
  final String name;
  final String email;
  final DateTime joinedAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.joinedAt,
  });

  // Convert UserModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'joinedAt': joinedAt.toIso8601String(),
    };
  }

  // Create UserModel from Firestore Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      joinedAt: DateTime.parse(map['joinedAt']),
    );
  }
}
