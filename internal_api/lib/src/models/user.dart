class User {
  final String id;
  final String username;
  final String passwordHash;
  final List<String> roleIds;

  User({
    required this.id,
    required this.username,
    required this.passwordHash,
    required this.roleIds,
  });
}
