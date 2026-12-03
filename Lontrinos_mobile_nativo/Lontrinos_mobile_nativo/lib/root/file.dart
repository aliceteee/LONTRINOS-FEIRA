// ROOT - Arquivo central (mantive seu arquivo original)
// Use para guardar funções globais, constantes, helpers
import 'dart:io';

class FileHelper {
  static Future<void> saveFile(String path, String content) async {
    final file = File(path);
    await file.writeAsString(content);
  }
  
  // Adicione aqui suas funções que serão usadas em várias telas
  static String formatPreco(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }
}
