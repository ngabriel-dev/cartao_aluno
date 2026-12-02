import 'package:flutter/material.dart';

import 'tela_perfil.dart';
import 'tela_avisos.dart';
import 'tela_disciplinas.dart';
import 'aviso_modal.dart';

void main() {
  runApp(const MeuCampusApp());
}

class MeuCampusApp extends StatelessWidget {
  const MeuCampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu Campus',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int paginaAtual = 0;

  final List<Widget> telas = [
    const TelaPerfil(),
    const TelaAvisos(),
    const TelaDisciplinas(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: telas[paginaAtual],

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => const AvisoModal(),
          );
        },
        child: const Icon(Icons.info),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: paginaAtual,
        onTap: (index) {
          setState(() {
            paginaAtual = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Avisos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Disciplinas',
          ),
        ],
      ),
    );
  }
}