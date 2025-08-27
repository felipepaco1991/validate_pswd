import 'dart:io';
import 'package:validate_pswd/funcaoValidate.dart';

void main() {
  print('Digite sua senha:');
  String? senha = stdin.readLineSync();

  var resultado = validarSenha(senha ?? '');

  if (resultado.containsKey('sucesso')) {
    print(resultado['sucesso']);
  } else {
    print('Senha inválida! Está faltando:');
    for (var erro in resultado['erros']) {
      print('- $erro');
    }
  }
}
