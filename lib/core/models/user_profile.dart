class UserProfile {
  final int id;
  final String email;
  final String username;
  final String firstName;
  final String lastName;

  UserProfile({
    required this.id,
    required this.email,
    required this.username,
    required this.firstName,
    required this.lastName,
  });

  String get initials => '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'.toUpperCase();
  String get fullName => '$firstName $lastName';

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as Map<String, dynamic>;
    return UserProfile(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      firstName: name['firstname'] as String,
      lastName: name['lastname'] as String,
    );
  }
}