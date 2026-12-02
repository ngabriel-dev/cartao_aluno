import 'package:flutter/material.dart';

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

  final telas = [
    const TelaPerfil(),
    const TelaAvisos(),
    const TelaDisciplinas(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: telas[paginaAtual],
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

class TelaPerfil extends StatelessWidget {
  const TelaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil do Aluno'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              child: Icon(Icons.person, size: 60),
            ),
            SizedBox(height: 20),
            Text(
              'Nickolas Gabriel',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('Ciência da Computação'),
          ],
        ),
      ),
    );
  }
}

class TelaAvisos extends StatelessWidget {
  const TelaAvisos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avisos'),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.campaign),
            title: Text('Entrega do Projeto Flutter'),
            subtitle: Text('Prazo na próxima semana'),
          ),
          ListTile(
            leading: Icon(Icons.event),
            title: Text('Apresentação Final'),
            subtitle: Text('Data: Sexta-feira'),
          ),
        ],
      ),
    );
  }
}

class TelaDisciplinas extends StatelessWidget {
  const TelaDisciplinas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disciplinas'),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Programação Mobile'),
          ),
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Banco de Dados'),
          ),
          ListTile(
            leading: Icon(Icons.book),
            title: Text('Engenharia de Software'),
          ),
        ],
      ),
    );
  }
}