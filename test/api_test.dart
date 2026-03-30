import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  // ATENÇÃO: O seu Node.js (server.js) precisa estar rodando para este teste passar!
  const String urlTeste = "http://127.0.0.1:8000/funcionarios";

  test('Verificar se o Servidor Node.js está Online e respondendo', () async {
    try {
      final response = await http.get(Uri.parse(urlTeste));

      // O código 200 significa "OK/Sucesso" na internet
      expect(response.statusCode, 200, reason: "O servidor não retornou status 200. Verifique se o server.js está ligado.");
      
      // Verifica se o que voltou é uma lista (mesmo que vazia [])
      final dados = json.decode(response.body);
      expect(dados, isA<List>(), reason: "O servidor deveria retornar uma lista de funcionários.");
      
      print("✅ CONEXÃO COM SUCESSO: O servidor está pronto para o BMT FlowTime!");
    } catch (e) {
      fail("❌ FALHA TOTAL: Não foi possível alcançar o servidor. Erro: $e");
    }
  });
}