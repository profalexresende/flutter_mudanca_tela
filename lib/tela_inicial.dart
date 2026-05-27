import 'package:flutter/material.dart';
import 'segunda_tela.dart';

class TelaInicial extends StatelessWidget {
  TelaInicial({super.key});

  final nome = TextEditingController();
  final email = TextEditingController();

  void abrirSegundaTela(BuildContext context) {
    Navigator.push(
      // contexto atual do aplicativo
      context,
      // cria o caminho para outra tela
      MaterialPageRoute(
        // informa qual tela será aberta
        builder: (context)
        => SegundaTela(
          // envia o texto digitado
          nome: nome.text,
          // envia o texto digitado
          email: email.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tela Inicial",
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nome,
              decoration:
                  const InputDecoration(
                labelText:
                    "Digite seu nome",
              ),
            ),

            TextField(
              controller: email,
              decoration:
                  const InputDecoration(
                labelText:
                    "Digite seu email",
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                abrirSegundaTela(
                    context);
              },
              child: const Text("Enviar"),
            ),
          ],
        ),
      ),
    );
  }
}