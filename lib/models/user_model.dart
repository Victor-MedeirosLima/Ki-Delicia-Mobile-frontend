class UserModel {
  final int id;
  final String nome;
  final String email;
  final String token;

  UserModel({
    required this.id,
    required this.nome,
    required this.email,
    required this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      nome: json['nome'],
      email: json['email'],
      token: json['token'] ?? '',
    );
  }
}