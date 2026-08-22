class AuthResponse {
  final String accessToken;
  final String refreshToken;
  final AuthUser user;

  AuthResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['accessToken'] ?? json['access_token'] ?? '',
      refreshToken: json['refreshToken'] ?? json['refresh_token'] ?? '',
      user: AuthUser.fromJson(json['user'] ?? json['usuario'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'user': user.toJson(),
    };
  }
}

class AuthUser {
  final String id;
  final String email;
  final String nombre;
  final String rol;
  final String? telefono;

  AuthUser({
    required this.id,
    required this.email,
    required this.nombre,
    required this.rol,
    this.telefono,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id']?.toString() ?? '',
      email: json['email'] ?? '',
      nombre: json['nombre'] ?? json['name'] ?? '',
      rol: json['rol'] ?? json['role'] ?? 'CLIENTE',
      telefono: json['telefono'] ?? json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'nombre': nombre,
      'rol': rol,
      'telefono': telefono,
    };
  }
}
