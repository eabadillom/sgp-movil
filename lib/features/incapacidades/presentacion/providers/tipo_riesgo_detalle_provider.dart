import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/incapacidades.dart';

final tipoRiesgoProvider = StateNotifierProvider<TipoRiesgoDetalleNotifier, TipoRiesgoDetalleState> ((ref) 
{
  final riesgoTrabajoRepository = ref.watch(incapacidadDetalleRepositoryProvider);

  return TipoRiesgoDetalleNotifier(riesgoTrabajoRepository);
});

class TipoRiesgoDetalleNotifier extends StateNotifier<TipoRiesgoDetalleState> 
{
  final IncapacidadDetalleRepository incapacidadDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('TipoRiesgoDetalleNotifier');

  TipoRiesgoDetalleNotifier(this.incapacidadDetalleRepository) : super(TipoRiesgoDetalleState.initial());

  Future<void> obtenerTipoRiesgo() async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incapacidadDetalleRepository.getTipoRiesgo();

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, tipoRiesgo: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

}

class TipoRiesgoDetalleState
{
  final bool isLoading;
  final List<TipoRiesgo> tipoRiesgo;
  final String? errorMessage;

  TipoRiesgoDetalleState({
    this.isLoading = false,
    this.tipoRiesgo = const [],
    this.errorMessage,
  });

  factory TipoRiesgoDetalleState.initial() => TipoRiesgoDetalleState();

  TipoRiesgoDetalleState copyWith({
    bool? isLoading,
    List<TipoRiesgo>? tipoRiesgo,
    String? errorMessage,
    bool clearError = false,
  }) => TipoRiesgoDetalleState(
    isLoading: isLoading ?? this.isLoading,
    tipoRiesgo: tipoRiesgo ?? this.tipoRiesgo,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}