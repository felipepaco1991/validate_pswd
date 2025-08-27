Map<String, dynamic> validarSenha(String senha) {
  List<String> erros = [];

  if (senha.length < 8) {
    erros.add('Pelo menos 8 caracteres');
  }

  if (!RegExp(r'[A-Z]').hasMatch(senha)) {
    erros.add('Pelo menos uma letra maiúscula');
  }

  if (!RegExp(r'[a-z]').hasMatch(senha)) {
    erros.add('Pelo menos uma letra minúscula');
  }

  if (!RegExp(r'\d').hasMatch(senha)) {
    erros.add('Pelo menos um número');
  }

  if (!RegExp(r'[!@#\$&*~]').hasMatch(senha)) {
    erros.add('Pelo menos um caractere especial (!@#\$&*~)');
  }

  if (erros.isEmpty) {
    return {'sucesso': 'Senha válida!'};
  } else {
    return {'erros': erros};
  }
}
