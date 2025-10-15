import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/cliente_viewmodel.dart';
import 'cadastro_cliente_page.dart';
import 'cadastro_cidade_page.dart';

class ListaClientesPage extends StatefulWidget {
  const ListaClientesPage({super.key});

  @override
  State<ListaClientesPage> createState() => _ListaClientesPageState();
}

class _ListaClientesPageState extends State<ListaClientesPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ClienteViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Clientes (MVVM + SQLite)')),

      // 🔹 Dois FABs: cidade e cliente
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            icon: const Icon(Icons.location_city),
            label: const Text('Cadastrar Cidade'),
            backgroundColor: Colors.orange,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CadastroCidadePage()),
              );
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            icon: const Icon(Icons.person_add),
            label: const Text('Cadastrar Cliente'),
            backgroundColor: Colors.blue,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CadastroClientePage()),
              );
              await vm.loadClientes(_searchController.text);
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // 🔹 Campo de pesquisa
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Pesquisar por nome',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) async {
                await vm.loadClientes(value);
              },
            ),
          ),

          // 🔹 Lista de clientes
          Expanded(
            child: vm.clientes.isEmpty
                ? const Center(child: Text('Nenhum cliente encontrado'))
                : ListView.builder(
                    itemCount: vm.clientes.length,
                    itemBuilder: (context, index) {
                      final dto = vm.clientes[index];
                      return ListTile(
                        title: Text(dto.nome),
                        subtitle: Text(dto.subtitulo),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Editar cliente
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        CadastroClientePage(clienteDTO: dto),
                                  ),
                                );
                                await vm.loadClientes(_searchController.text);
                              },
                            ),

                            // Excluir cliente
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await vm.removerCliente(dto.codigo!);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
