class UserEntity {
  final String id;
  final String name;
  final String phoneNumber;
  final String bio;
  final String? fcm;

  UserEntity({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.bio,
    this.fcm,
  });
}
