import 'package:flutter/material.dart';

class TelaDeInicio extends StatelessWidget {
  const TelaDeInicio({super.key});

  static const Color _primaryBlue = Color.fromARGB(255, 22, 81, 243);

  void _navegar(BuildContext context, String rota) {
    Navigator.pushNamed(context, rota);
  }

  void _navegarMenu(BuildContext context, String rota) {
    Navigator.pop(context);
    Navigator.pushNamed(context, rota);
  }

  void _sair(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _primaryBlue,
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Image.asset(
              "asset/image/logo_app.png",
              height: 45,
            ),
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: const EdgeInsets.only(top: 40),
          children: [
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil do Usuário'),
              onTap: () => _navegarMenu(context, '/perfil'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configurações'),
              onTap: () => _navegarMenu(context, '/configuracoes'),
            ),
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text('Segurança'),
              onTap: () => _navegarMenu(context, '/seguranca'),
            ),
            ListTile(
              leading: const Icon(Icons.savings),
              title: const Text('Cofre / Backups'),
              onTap: () => _navegarMenu(context, '/cofre'),
            ),
            ListTile(
              leading: const Icon(Icons.workspace_premium),
              title: const Text('Planos'),
              onTap: () => _navegarMenu(context, '/planos'),
            ),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text('Precisa de Ajuda?'),
              onTap: () => _navegarMenu(context, '/ajuda'),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sair do Aplicativo'),
              onTap: () => _sair(context),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _menuButton(
              onPressed: () => _navegar(context, '/adicionar-senha'),
              icon: Icons.add,
              label: 'Adicionar Senha',
            ),
            const SizedBox(height: 20),
            _menuButton(
              onPressed: () => _navegar(context, '/acessar-senhas'),
              icon: Icons.visibility,
              label: 'Acessar Senhas',
            ),
            const SizedBox(height: 20),
            _menuButton(
              onPressed: () => _navegar(context, '/bancos'),
              icon: Icons.savings,
              label: 'Bancos',
            ),
            const SizedBox(height: 20),
            _menuButton(
              onPressed: () => _navegar(context, '/emails'),
              icon: Icons.email,
              label: 'E-mails',
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryBlue,
        foregroundColor: Colors.white,
        minimumSize: const Size(250, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}