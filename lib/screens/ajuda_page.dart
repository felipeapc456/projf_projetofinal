import 'package:flutter/material.dart';
import 'pagina_base.dart';

class AjudaPage extends StatelessWidget {
  const AjudaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PaginaBase(
      titulo: 'Precisa de Ajuda?',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExpansionTile(
            title: const Text('Como adicionar uma senha?'),
            children: const [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Na tela inicial, toque em "Adicionar Senha", preencha os dados e salve.',
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('Como fazer backup?'),
            children: const [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Abra o menu lateral, vá em "Cofre / Backups" e toque em "Fazer backup agora".',
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('Como assinar um plano?'),
            children: const [
              Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No menu lateral, escolha "Planos", selecione Básico ou Premium e finalize o pagamento.',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              labelText: 'Envie sua dúvida',
              prefixIcon: const Icon(Icons.message),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Mensagem enviada! Responderemos em breve.')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: PaginaBase.primaryBlue,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(50),
            ),
            child: const Text('Enviar mensagem'),
          ),
        ],
      ),
    );
  }
}
