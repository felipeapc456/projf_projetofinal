import 'package:flutter/material.dart';

class PaginaBase extends StatelessWidget {
  const PaginaBase({
    super.key,
    required this.titulo,
    required this.body,
  });

  static const Color primaryBlue = Color.fromARGB(255, 22, 81, 243);

  final String titulo;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Image.asset(
              "asset/image/logo_app.png",
              height: 45,
            ),
          )
        ],
        title: Text(
          titulo,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: body,
      ),
    );
  }
}
