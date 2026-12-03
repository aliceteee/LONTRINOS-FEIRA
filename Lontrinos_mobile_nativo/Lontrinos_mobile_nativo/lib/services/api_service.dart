
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static String get url => const String.fromEnvironment('API_URL', defaultValue: '') .isNotEmpty ? const String.fromEnvironment('API_URL') : (kIsWeb || defaultTargetPlatform != TargetPlatform.android ? 'http://localhost:3000/api' : 'http://10.0.2.2:3000/api');
  static String? token;
  static Map<String,dynamic> usuario = {};
  static Future<dynamic> request(String path, {String method = 'GET', Map<String,dynamic>? body}) async {
    final req = http.Request(method, Uri.parse('$url$path'));
    req.headers['Content-Type'] = 'application/json';
    if(token != null) req.headers['Authorization'] = 'Bearer $token';
    if(body != null) req.body = jsonEncode(body);
    final r = await http.Response.fromStream(await req.send());
    final data = r.body.isEmpty ? null : jsonDecode(r.body);
    if(r.statusCode < 200 || r.statusCode >= 300) throw Exception(data is Map ? data['erro'] ?? data['message'] ?? 'Erro na API' : 'Erro na API');
    return data;
  }

  // Verifica se o backend está funcionando
  static Future<bool> verificarConexao() async {
    try {
      final resposta = await http.get(
        Uri.parse(url),
      );

      return resposta.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // Cadastra um novo usuário
  static Future<Map<String, dynamic>> cadastrar({
    required String nome,
    required String cpf,
    required String apelido,
    required String email,
    required String senha,
  }) async {
    try {
      final resposta = await http.post(
        Uri.parse('$url/leitores/cadastrar'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'nome': nome,
          'cpf': cpf,
          'apelido': apelido,
          'email': email,
          'senha': senha,
        }),
      );

      final dados = jsonDecode(resposta.body);

      if (dados is! Map<String, dynamic>) {
        throw Exception('Resposta inválida do servidor.');
      }

      if (dados.containsKey('erro')) {
        throw Exception(dados['erro'].toString());
      }

      if (resposta.statusCode < 200 ||
          resposta.statusCode >= 300) {
        throw Exception('Erro ao realizar cadastro.');
      }

      return dados;
    } catch (e) {
      rethrow;
    }
  }

  // Faz login e recebe o token JWT
  static Future<Map<String, dynamic>> login({
    required String email,
    required String senha,
  }) async {
    final resposta = await http.post(
      Uri.parse('$url/leitores/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'senha': senha,
      }),
    );

    final dados = jsonDecode(resposta.body);

    if (dados is! Map<String, dynamic>) {
      throw Exception('Resposta inválida do servidor.');
    }

    if (dados.containsKey('erro')) {
      throw Exception(dados['erro'].toString());
    }

    if (resposta.statusCode < 200 ||
        resposta.statusCode >= 300) {
      throw Exception('Erro ao fazer login.');
    }

    return dados;
  }

  // Busca as informações de um usuário autenticado
  static Future<Map<String, dynamic>> buscarUsuario({
    required int id,
    required String token,
  }) async {
    final resposta = await http.get(
      Uri.parse('$url/usuarios/buscar/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    final dados = jsonDecode(resposta.body);

    if (dados is! Map<String, dynamic>) {
      throw Exception('Resposta inválida do servidor.');
    }

    if (dados.containsKey('erro')) {
      throw Exception(dados['erro'].toString());
    }

    if (resposta.statusCode < 200 ||
        resposta.statusCode >= 300) {
      throw Exception('Erro ao buscar usuário.');
    }

    return dados;
  }
}
