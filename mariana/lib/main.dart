import 'package:flutter/material.dart';

void main() {
  runApp(const LojaPerfumesApp());
}

class LojaPerfumesApp extends StatelessWidget {
  const LojaPerfumesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Loja de Perfumes',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const HomePage(),
    );
  }
}

class Perfume {
  String nome;
  String marca;
  int quantidade;
  bool disponivel;

  Perfume({
    required this.nome,
    required this.marca,
    required this.quantidade,
    this.disponivel = true,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final nomeController = TextEditingController();
  final marcaController = TextEditingController();
  final quantidadeController = TextEditingController();

  List<Perfume> perfumes = [];

  void cadastrarPerfume() {
    if (nomeController.text.isEmpty ||
        marcaController.text.isEmpty ||
        quantidadeController.text.isEmpty) {
      return;
    }

    setState(() {
      perfumes.add(
        Perfume(
          nome: nomeController.text,
          marca: marcaController.text,
          quantidade: int.parse(quantidadeController.text),
        ),
      );
    });

    nomeController.clear();
    marcaController.clear();
    quantidadeController.clear();
  }

  void excluirPerfume(int index) {
    setState(() {
      perfumes.removeAt(index);
    });
  }

  void alterarDisponibilidade(int index, bool? value) {
    setState(() {
      perfumes[index].disponivel = value!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Loja de Perfumes"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: "Nome do Perfume",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: marcaController,
              decoration: const InputDecoration(
                labelText: "Marca",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: quantidadeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Quantidade em Estoque",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: cadastrarPerfume,
                child: const Text("Cadastrar Perfume"),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: perfumes.isEmpty
                  ? const Center(
                child: Text(
                  "Nenhum perfume cadastrado.",
                  style: TextStyle(fontSize: 18),
                ),
              )
                  : ListView.builder(
                itemCount: perfumes.length,
                itemBuilder: (context, index) {
                  final perfume = perfumes[index];

                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: perfume.disponivel,
                        onChanged: (value) =>
                            alterarDisponibilidade(index, value),
                      ),
                      title: Text(perfume.nome),
                      subtitle: Text(
                        "Marca: ${perfume.marca}\nEstoque: ${perfume.quantidade}",
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        onPressed: () => excluirPerfume(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}