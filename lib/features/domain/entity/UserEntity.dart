class UserEntity {
  final String id;
  final String name;
  final String email;
  final String photoUrl;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
  });

  // Optional: Override toString() for easy debugging and logging
  @override
  String toString() {
    return 'UserEntity(id: $id, name: $name, email: $email, photoUrl: $photoUrl)';
  }
}