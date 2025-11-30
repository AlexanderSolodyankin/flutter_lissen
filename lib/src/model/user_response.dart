class UserResponse {
  final int id;
  final String username;

  UserResponse({required this.id, required this.username});

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: json['id'] as int,
      username: json['username'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'username': username};
}
