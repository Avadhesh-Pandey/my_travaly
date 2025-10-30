class UserViewModel {
  final String id;
  final String name;
  final String email;
  final String photoUrl;

  const UserViewModel({
    required this.id,
    required this.name,
    required this.email,
    required this.photoUrl,
  });

  @override
  String toString() {
    return 'UserViewModel(name: $name, email: $email)';
  }
}