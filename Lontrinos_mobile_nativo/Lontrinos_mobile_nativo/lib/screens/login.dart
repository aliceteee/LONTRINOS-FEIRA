
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui/style/color.dart';
import '../services/api_service.dart';
import '../navigation_menu.dart';
import 'cadastro.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailCtrl = TextEditingController();
  final senhaCtrl = TextEditingController();

  bool mostrarSenha = false;
  bool carregando = false;

  // Dados recebidos do backend após o login.
  // Por enquanto ficam disponíveis nesta tela.
  String? token;
  Map<String, dynamic>? usuario;

  @override
  void dispose() {
    emailCtrl.dispose();
    senhaCtrl.dispose();
    super.dispose();
  }

  Future<void> entrar() async {
    if (!_formKey.currentState!.validate() || carregando) {
      return;
    }

    setState(() {
      carregando = true;
    });

    try {
      final dados = await ApiService.login(
        email: emailCtrl.text.trim(),
        senha: senhaCtrl.text,
      );

      // A API retorna token e usuario quando autentica.
      final tokenRecebido = dados['token'];
      final usuarioRecebido = dados['usuario'];

      if (tokenRecebido is! String ||
          tokenRecebido.isEmpty ||
          usuarioRecebido is! Map) {
        throw Exception('Resposta de login inválida.');
      }

      token = tokenRecebido;
      ApiService.token = tokenRecebido;
      ApiService.usuario = Map<String,dynamic>.from(usuarioRecebido);
      usuario = Map<String, dynamic>.from(usuarioRecebido);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const NavigationMenu(),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      String mensagem = e.toString().replaceFirst('Exception: ', '');

      if (mensagem.contains('ClientException') ||
          mensagem.contains('XMLHttpRequest')) {
        mensagem = 'Não foi possível conectar ao servidor. '
            'Confira se o backend está ligado.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensagem),
          backgroundColor: AppColors.burgundy,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          carregando = false;
        });
      }
    }
  }

  void abrirCadastro() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CadastroScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 25,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _logo(),
                  const SizedBox(height: 20),
                  Text(
                    'Lontrinos',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: AppColors.burgundy,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '✦ CLUBE DO LIVRO ✦',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      letterSpacing: 3,
                      fontWeight: FontWeight.bold,
                      color: AppColors.orange,
                    ),
                  ),
                  const SizedBox(height: 35),
                  _formulario(),
                  const SizedBox(height: 25),
                  Text(
                    'Entre páginas, histórias e novas amizades.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _logo() {
    return Container(
      width: 125,
      height: 125,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.yellow,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.burgundy.withValues(alpha: 0.10),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          'assets/images/lontrinoslogo.png',
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.auto_stories,
              size: 65,
              color: AppColors.burgundy,
            );
          },
        ),
      ),
    );
  }

  Widget _formulario() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColors.yellow),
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
              'Bem-vindo de volta!',
              style: GoogleFonts.playfairDisplay(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.burgundy,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Entre na sua conta para continuar sua jornada literária.',
              style: GoogleFonts.inter(
                fontSize: 12,
                height: 1.6,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 25),
            _rotulo('E-mail'),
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
            const SizedBox(height: 20),
            _rotulo('Senha'),
            TextFormField(
              controller: senhaCtrl,
              obscureText: !mostrarSenha,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => entrar(),
              decoration: _decoracaoCampo(
                'Digite sua senha',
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
                  return 'Informe sua senha';
                }
                return null;
              },
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: carregando ? null : entrar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.burgundy,
                  foregroundColor: AppColors.yellow,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: carregando
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.yellow,
                        ),
                      )
                    : Text(
                        'Entrar',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 23),
            Row(
              children: [
                const Expanded(
                  child: Divider(color: AppColors.yellow),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'OU',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                const Expanded(
                  child: Divider(color: AppColors.yellow),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Ainda não tem uma conta?',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: carregando ? null : abrirCadastro,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.burgundy,
                  side: const BorderSide(color: AppColors.burgundy),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  'Criar minha conta',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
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

  InputDecoration _decoracaoCampo(String dica, IconData icone) {
    return InputDecoration(
      hintText: dica,
      hintStyle: GoogleFonts.inter(
        fontSize: 12,
        color: AppColors.textSecondary,
      ),
      prefixIcon: Icon(icone, color: AppColors.orange),
      filled: true,
      fillColor: AppColors.beigeLight,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 17,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: AppColors.yellow),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: AppColors.yellow),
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
