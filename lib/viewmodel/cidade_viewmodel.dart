import 'package:flutter/material.dart';
import '../repository/cidade_repository.dart';
import '../db/cidade.dart';

class CidadeViewModel extends ChangeNotifier {
  final CidadeRepository _repository;
  List<Cidade> _cidades = [];
  String _ultimoFiltro = '';

  CidadeViewModel(this._repository) {
    loadCidades();
  }

  List<Cidade> get cidades => _cidades;

  Future<void> loadCidades([String filtro = '']) async {
    _ultimoFiltro = filtro;
    _cidades = await _repository.buscar(filtro: filtro);
    notifyListeners();
  }

  Future<void> adicionarCidade({
    required String nome,
    required String estado,
  }) async {
    await _repository.inserir(Cidade(nomeCidade: nome, estado: estado));
    await loadCidades(_ultimoFiltro);
  }

  Future<void> removerCidade(int id) async {
    await _repository.excluir(id);
    await loadCidades(_ultimoFiltro);
  }
}
