import 'package:flutter/material.dart';
import '../screens/acessar_senhas_page.dart';
import '../screens/home_page.dart';
import '../screens/adicionar_senha_page.dart';
import '../screens/ajuda_page.dart';
import '../screens/bancos_page.dart';
import '../screens/cadastro_page.dart';
import '../screens/cofre_page.dart';
import '../screens/configuracoes_page.dart';
import '../screens/emails_page.dart';

import '../screens/pagamento_page.dart';
import '../screens/perfil_page.dart';
import '../screens/planos_page.dart';
import '../screens/seguranca_page.dart';
import '../screens/tela_de_inicio.dart';

void main() {
  runApp(const ProjFinalApp());
}

class ProjFinalApp extends StatelessWidget {
  const ProjFinalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gerenciador de Senhas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 22, 81, 243),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return _rota(const HomePage());
          case '/cadastro':
            return _rota(const CadastroPage());
          case '/inicio':
            return _rota(const TelaDeInicio());
          case '/adicionar-senha':
            return _rota(const AdicionarSenhaPage());
          case '/acessar-senhas':
            return _rota(const AcessarSenhasPage());
          case '/bancos':
            return _rota(const BancosPage());
          case '/emails':
            return _rota(const EmailsPage());
          case '/perfil':
            return _rota(const PerfilPage());
          case '/configuracoes':
            return _rota(const ConfiguracoesPage());
          case '/seguranca':
            return _rota(const SegurancaPage());
          case '/cofre':
            return _rota(const CofrePage());
          case '/ajuda':
            return _rota(const AjudaPage());
          case '/planos':
            return _rota(const PlanosPage());
          case '/pagamento':
            final args = settings.arguments as Map<String, dynamic>? ?? {};
            return _rota(
              PagamentoPage(
                nomePlano: args['plano'] as String? ?? 'Plano',
                valor: (args['valor'] as num?)?.toDouble() ?? 0,
              ),
            );
          default:
            return _rota(const HomePage());
        }
      },
    );
  }

  MaterialPageRoute<void> _rota(Widget pagina) {
    return MaterialPageRoute<void>(builder: (_) => pagina);
  }
}
