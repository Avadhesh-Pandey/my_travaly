class UserModel {
  final String id;
  final String? displayName;
  final String? email;
  final String? photoUrl;

  UserModel({
    required this.id,
    this.displayName,
    this.email,
    this.photoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      displayName: json['displayName'] as String?,
      email: json['email'] as String?,
      photoUrl: json['photoUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'displayName': displayName,
      'email': email,
      'photoUrl': photoUrl,
    };
  }

  @override
  String toString() {
    return 'UserModel(id: $id, displayName: $displayName, email: $email, photoUrl: $photoUrl)';
  }
}