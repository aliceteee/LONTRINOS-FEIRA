
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui/style/color.dart';
import '../services/api_service.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();

  final cpfCtrl = TextEditingController();
  final apelidoCtrl = TextEditingController();
  final nomeCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final senhaCtrl = TextEditingController();
  final confirmarSenhaCtrl = TextEditingController();
  final livroCtrl = TextEditingController();

  bool mostrarSenha = false;
  bool mostrarConfirmacao = false;
  bool aceitouTermos = false;

  @override
  void dispose() {
    nomeCtrl.dispose();
    cpfCtrl.dispose();
    apelidoCtrl.dispose();
    emailCtrl.dispose();
    senhaCtrl.dispose();
    confirmarSenhaCtrl.dispose();
    livroCtrl.dispose();
    super.dispose();
  }

  Future<void> cadastrar() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!aceitouTermos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Você precisa aceitar os termos para continuar.',
          ),
          backgroundColor: AppColors.burgundy,
        ),
      );
      return;
    }

    try {
      await ApiService.cadastrar(nome: nomeCtrl.text.trim(), cpf: cpfCtrl.text.replaceAll(RegExp(r'[^0-9]'), ''), apelido: apelidoCtrl.text.trim(), email: emailCtrl.text.trim(), senha: senhaCtrl.text);
      if (!mounted) return;
      Navigator.pop(context);
    } catch(e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: AppBar(
        backgroundColor: AppColors.beige,
        foregroundColor: AppColors.burgundy,
        elevation: 0,
        title: Text(
          'Criar conta',
          style: GoogleFonts.playfairDisplay(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: AppColors.burgundy,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 20, 22, 35),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 450,
              ),
              child: Column(
                children: [
                  _cabecalho(),
                  const SizedBox(height: 25),
                  _formulario(),
                  const SizedBox(height: 25),
                  Text(
                    'Toda grande história começa com um capítulo.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _cabecalho() {
    return Column(
      children: [
        Container(
          width: 110,
          height: 110,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: AppColors.yellow,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.burgundy.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Image.asset(
            'assets/images/lontrinoslogo.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.auto_stories,
                size: 55,
                color: AppColors.burgundy,
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        Text(
          'Sua história começa aqui',
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            fontSize: 29,
            fontWeight: FontWeight.bold,
            color: AppColors.burgundy,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          '✦ JUNTE-SE AO LONTRINOS ✦',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: AppColors.orange,
          ),
        ),

        const SizedBox(height: 14),

        Text(
          'Crie sua conta e faça parte de uma comunidade '
          'apaixonada por livros, histórias e novas descobertas.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 13,
            height: 1.7,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _formulario() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.yellow,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.burgundy.withValues(alpha: 0.07),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Crie sua conta',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.burgundy,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Preencha seus dados para começar.',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 25),

            _rotulo('Nome completo'),

            TextFormField(
              controller: nomeCtrl,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              decoration: _decoracaoCampo(
                'Digite seu nome completo',
                Icons.person_outline,
              ),
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'Informe seu nome';
                }

                if (valor.trim().length < 3) {
                  return 'Digite um nome válido';
                }

                return null;
              },
            ),

            const SizedBox(height: 18),

            _rotulo('E-mail'),

            TextFormField(controller: apelidoCtrl, decoration: const InputDecoration(labelText: 'Nome de usuário'), validator: (v) => v == null || v.trim().isEmpty ? 'Informe seu nome de usuário' : null),
            const SizedBox(height: 16),
            TextFormField(controller: cpfCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'CPF'), validator: (v) => (v ?? '').replaceAll(RegExp(r'[^0-9]'), '').length != 11 ? 'Informe o CPF' : null),
            const SizedBox(height: 16),
            TextFormField(
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: _decoracaoCampo(
                'Digite seu e-mail',
                Icons.email_outlined,
              ),
              validator: (valor) {
                final email = valor?.trim() ?? '';

                if (email.isEmpty) {
                  return 'Informe seu e-mail';
                }

                if (!email.contains('@') ||
                    !email.split('@').last.contains('.')) {
                  return 'Digite um e-mail válido';
                }

                return null;
              },
            ),

            const SizedBox(height: 18),

            _rotulo('Senha'),

            TextFormField(
              controller: senhaCtrl,
              obscureText: !mostrarSenha,
              textInputAction: TextInputAction.next,
              decoration: _decoracaoCampo(
                'Crie uma senha',
                Icons.lock_outline,
              ).copyWith(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      mostrarSenha = !mostrarSenha;
                    });
                  },
                  icon: Icon(
                    mostrarSenha
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.orange,
                  ),
                ),
              ),
              validator: (valor) {
                if (valor == null || valor.isEmpty) {
                  return 'Crie uma senha';
                }

                if (valor.length < 6) {
                  return 'A senha deve ter pelo menos 6 caracteres';
                }

                return null;
              },
            ),

            const SizedBox(height: 18),

            _rotulo('Confirmar senha'),

            TextFormField(
              controller: confirmarSenhaCtrl,
              obscureText: !mostrarConfirmacao,
              textInputAction: TextInputAction.next,
              decoration: _decoracaoCampo(
                'Digite sua senha novamente',
                Icons.lock_reset_outlined,
              ).copyWith(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      mostrarConfirmacao = !mostrarConfirmacao;
                    });
                  },
                  icon: Icon(
                    mostrarConfirmacao
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.orange,
                  ),
                ),
              ),
              validator: (valor) {
                if (valor == null || valor.isEmpty) {
                  return 'Confirme sua senha';
                }

                if (valor != senhaCtrl.text) {
                  return 'As senhas não são iguais';
                }

                return null;
              },
            ),

            const SizedBox(height: 18),

            _rotulo('Livro favorito (opcional)'),

            TextFormField(
              controller: livroCtrl,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              decoration: _decoracaoCampo(
                'Qual é seu livro favorito?',
                Icons.menu_book_outlined,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: aceitouTermos,
                  activeColor: AppColors.burgundy,
                  onChanged: (valor) {
                    setState(() {
                      aceitouTermos = valor ?? false;
                    });
                  },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 11),
                    child: Text(
                      'Li e concordo com os termos de uso '
                      'e a política de privacidade.',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        height: 1.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: cadastrar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.burgundy,
                  foregroundColor: AppColors.yellow,
                  padding: const EdgeInsets.symmetric(
                    vertical: 17,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  'Criar minha conta',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    'Já tem uma conta?',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Entrar',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.burgundy,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _rotulo(String texto) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        texto,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.burgundy,
        ),
      ),
    );
  }

  InputDecoration _decoracaoCampo(
    String dica,
    IconData icone,
  ) {
    return InputDecoration(
      hintText: dica,
      hintStyle: GoogleFonts.inter(
        fontSize: 12,
        color: AppColors.textSecondary,
      ),
      prefixIcon: Icon(
        icone,
        color: AppColors.orange,
      ),
      filled: true,
      fillColor: AppColors.beigeLight,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 17,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: AppColors.yellow,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: AppColors.yellow,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: AppColors.burgundy,
          width: 2,
        ),
      ),
    );
  }
}
