import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "https://ki-delicia-mobile.onrender.com";

  static Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // ==================== USUARIO ====================

  static Future<Map<String, dynamic>> login(String email, String senha) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Usuario/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'senha': senha}),
    );

    // UTF-8 explícito para evitar crash com caracteres especiais
    final body = utf8.decode(response.bodyBytes);
    final data = jsonDecode(body);

    if (response.statusCode == 200) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token']);
      await prefs.setInt('usuarioId', data['id']);
      return data;
    }

    throw Exception(data['erro'] ?? 'Erro no login');
  }

  static Future<void> cadastrarUsuario({
    required String nome,
    required String email,
    required String senha,
    String telefone = '',
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Usuario'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nome': nome,
        'email': email,
        'senha': senha,
        'telefone': telefone,
        'cargo': 1,
      }),
    );

    if (response.statusCode != 201) {
      final body = utf8.decode(response.bodyBytes);
      final data = jsonDecode(body);
      throw Exception(data['erro'] ?? 'Erro ao cadastrar usuário');
    }
  }

  static Future<List<dynamic>> getUsuarios() async {
    final response = await http.get(
      Uri.parse('$baseUrl/Usuario'),
      headers: await _headers(),
    );
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    }
    throw Exception('Erro ao buscar usuários');
  }

  static Future<Map<String, dynamic>> getUsuarioById(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/Usuario/$id'),
      headers: await _headers(),
    );
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    }
    throw Exception('Erro ao buscar usuário');
  }

  static Future<void> updateUsuario({
    required int id,
    required String nome,
    required String email,
    required String senha,
    String telefone = '',
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/Usuario/$id'),
      headers: await _headers(),
      body: jsonEncode({
        'id': id,
        'nome': nome,
        'email': email,
        'senha': senha,
        'telefone': telefone,
        'cargo': 1,
      }),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao atualizar usuário');
    }
  }

  static Future<void> deleteUsuario(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/Usuario/$id'),
      headers: await _headers(),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao deletar usuário');
    }
  }

  static Future<String> solicitarRedefinicaoSenha(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Usuario/Redefinir-Senha'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );
    final data = jsonDecode(utf8.decode(response.bodyBytes));
    if (response.statusCode == 200) return data['mensagem'] ?? '';
    throw Exception(data['erro'] ?? 'Erro ao solicitar redefinição de senha');
  }

  static Future<String> confirmarRedefinicaoSenha({
    required String email,
    required String codigo,
    required String novaSenha,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Usuario/Confirmar-Redefinicao'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'codigo': codigo, 'novaSenha': novaSenha}),
    );
    final data = jsonDecode(utf8.decode(response.bodyBytes));
    if (response.statusCode == 200) return data['mensagem'] ?? '';
    throw Exception(data['erro'] ?? 'Erro ao redefinir senha');
  }

  // ==================== PRODUTO ====================

  static Future<List<dynamic>> getProdutos() async {
    final response = await http.get(Uri.parse('$baseUrl/Produto'));
    if (response.statusCode == 200) {
      // UTF-8 explícito — evita crash com nomes como "Água Mineral"
      return jsonDecode(utf8.decode(response.bodyBytes));
    }
    throw Exception('Erro ao carregar produtos');
  }

  static Future<Map<String, dynamic>> getProdutoById(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/Produto/$id'),
      headers: await _headers(),
    );
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    }
    throw Exception('Erro ao buscar produto');
  }

  static Future<void> criarProduto({
    required String nome,
    required String descricao,
    required double preco,
    required String urlImagem,
    required int categoriaProduto,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Produto'),
      headers: await _headers(),
      body: jsonEncode({
        'nome': nome,
        'descricao': descricao,
        'preco': preco,
        'urlImagem': urlImagem,
        'categoriaProduto': categoriaProduto,
      }),
    );
    if (response.statusCode != 201) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao criar produto');
    }
  }

  static Future<void> updateProduto({
    required int id,
    required String nome,
    required String descricao,
    required double preco,
    required String urlImagem,
    required int categoriaProduto,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/Produto/$id'),
      headers: await _headers(),
      body: jsonEncode({
        'id': id,
        'nome': nome,
        'descricao': descricao,
        'preco': preco,
        'urlImagem': urlImagem,
        'categoriaProduto': categoriaProduto,
      }),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao atualizar produto');
    }
  }

  static Future<void> deleteProduto(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/Produto/$id'),
      headers: await _headers(),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao deletar produto');
    }
  }

  // ==================== PEDIDO ====================

  static Future<List<dynamic>> getPedidos() async {
    final response = await http.get(
      Uri.parse('$baseUrl/Pedido'),
      headers: await _headers(),
    );
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    }
    throw Exception('Erro ao buscar pedidos');
  }

  static Future<Map<String, dynamic>> getPedidoById(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/Pedido/$id'),
      headers: await _headers(),
    );
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes));
    }
    throw Exception('Erro ao buscar pedido');
  }

  static Future<void> criarPedido({
    required int usuarioId,
    required List<Map<String, dynamic>> itens,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Pedido'),
      headers: await _headers(),
      body: jsonEncode({'usuarioId': usuarioId, 'itens': itens}),
    );
    if (response.statusCode != 200 && response.statusCode != 201) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao criar pedido');
    }
  }

  static Future<void> updatePedido({required int id, required int status}) async {
    final response = await http.put(
      Uri.parse('$baseUrl/Pedido/$id'),
      headers: await _headers(),
      body: jsonEncode({'id': id, 'status': status}),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao atualizar pedido');
    }
  }

  static Future<void> deletePedido(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/Pedido/$id'),
      headers: await _headers(),
    );
    if (response.statusCode != 200) {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      throw Exception(data['erro'] ?? 'Erro ao deletar pedido');
    }
  }

  // ==================== AUTH ====================

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('usuarioId');
  }

  static Future<int?> getUsuarioIdLocal() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('usuarioId');
  }
}
