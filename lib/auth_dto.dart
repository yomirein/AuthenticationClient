class AuthRequest {
  String username;
  String password;

  AuthRequest(this.username, this.password);
}

class AuthResponse {
  String username;
  String userTemplate;

  AuthResponse(this.username, this.userTemplate);
}
