import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/asistencia/asistencia.dart';

final estatusRegistroNotifierProvider = StateNotifierProvider.autoDispose<EstatusRegistroNotifier, EstatusRegistroState>((ref) 
{
  final empleadoRepository = ref.watch(estatusRegistroRepositoryProvider);
  
  return EstatusRegistroNotifier(empleadoRepository);
});

class EstatusRegistroNotifier extends StateNotifier<EstatusRegistroState>
{
  final AsistenciaRepository asistenciaRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('EstatusRegistroNotifier');
  
  EstatusRegistroNotifier(this.asistenciaRepository) : super(EstatusRegistroState.initial());
  
  Future<void> obtenerEstatusRegistros() async
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await asistenciaRepository.obtenerEstatusRegistros();

    switch(resultados) {
      case Success():
        state = state.copyWith(isLoading: false, estatusRegistro: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class EstatusRegistroState
{
  final bool isLoading;
  final List<EstatusRegistro> estatusRegistro;
  final String? errorMessage;

  EstatusRegistroState({
    this.isLoading = false,
    this.estatusRegistro = const [],
    this.errorMessage,
  });

  factory EstatusRegistroState.initial() => EstatusRegistroState();

  EstatusRegistroState copyWith({
    bool? isLoading,
    List<EstatusRegistro>? estatusRegistro,
    String? errorMessage,
    bool clearError = false,
  }) => EstatusRegistroState(
    isLoading: isLoading ?? this.isLoading,
    estatusRegistro: estatusRegistro ?? this.estatusRegistro,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}
