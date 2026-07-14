/// A demo bank customer. In a production app this would be replaced by data
/// coming back from a real authentication API.
class UserModel {
  final String username;
  final String password;
  final String fullName;
  final String email;
  final String mobile;

  /// IDs of the [AccountModel]s linked to this customer's profile.
  final List<String> accountIds;

  const UserModel({
    required this.username,
    required this.password,
    required this.fullName,
    required this.email,
    required this.mobile,
    required this.accountIds,
  });
}
