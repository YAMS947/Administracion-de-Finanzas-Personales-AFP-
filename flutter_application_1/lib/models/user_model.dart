class UserModel {

  final int id;

  final String username;

  final String passwordHash;

  const UserModel({
    required this.id,
    required this.username,
    required this.passwordHash,
  });

}