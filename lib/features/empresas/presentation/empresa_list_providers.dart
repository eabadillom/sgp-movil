import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empresas/empresas.dart';

final empresaNotifierProvider = StateNotifierProvider<EmpresaNotifier, EmpresaState>((ref) 
{
  final empresaRepository = ref.watch(empresasRepositoryProvider);

  return EmpresaNotifier(empresaRepository);
});

class EmpresaNotifier extends StateNotifier<EmpresaState> 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpresaNotifier');
  final EmpresasRepository empresaRepository;
  bool _loaded = false;

  EmpresaNotifier(this.empresaRepository) : super(EmpresaState.initial());

  Future<void> loadEmpresas() async 
  {
    if (_loaded && state.empresas.isNotEmpty) return;

    await cargarEmpresas();

    _loaded = true;
  }

  Future<void> refreshEmpresas() async 
  {
    if (state.isLoading) return;

    _loaded = false;

    await cargarEmpresas();

    _loaded = true;
  }

  Future<void> cargarEmpresas() async 
  {
    log.setupLoggin();
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      clearErrorMessage: true,
    );

    final resultados = await empresaRepository.obtenerEmpresas();

    switch(resultados) {
      case Success():
        state = state.copyWith(isLoading: false, empresas: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class EmpresaState 
{
  final bool isLoading;
  final List<Empresa> empresas;
  final String? errorMessage;

  EmpresaState({
    this.isLoading = false,
    this.empresas = const [],
    this.errorMessage,
  });

  factory EmpresaState.initial() => EmpresaState();

  EmpresaState copyWith({
    bool? isLoading,
    List<Empresa>? empresas,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) => EmpresaState(
    isLoading: isLoading ?? this.isLoading,
    empresas: empresas ?? this.empresas,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
  );
}
