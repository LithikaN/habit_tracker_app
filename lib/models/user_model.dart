class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String avatarPath;
  final int totalPoints;

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    this.avatarPath = 'assets/default_avatar.png',
    this.totalPoints = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'avatarPath': avatarPath,
      'totalPoints': totalPoints,
    };
  }
}