import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/incapacidades.dart';

final riesgoTrabajoProvider = StateNotifierProvider<RiesgoTrabajoDetalleNotifier, RiesgoTrabajoDetalleState> ((ref) 
{
  final riesgoTrabajoRepository = ref.watch(incapacidadDetalleRepositoryProvider);

  return RiesgoTrabajoDetalleNotifier(riesgoTrabajoRepository);
});

class RiesgoTrabajoDetalleNotifier extends StateNotifier<RiesgoTrabajoDetalleState>
{
  final IncapacidadDetalleRepository incapacidadDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('RiesgoTrabajoDetalleNotifier');

  RiesgoTrabajoDetalleNotifier(this.incapacidadDetalleRepository) : super(RiesgoTrabajoDetalleState.initial());

  Future<void> obtenerRiesgoTrabajo() async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incapacidadDetalleRepository.getRiesgoTrabajo();

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, riesgoTrabajo: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

}

class RiesgoTrabajoDetalleState
{
  final bool isLoading;
  final List<RiesgoTrabajo> riesgoTrabajo;
  final String? errorMessage;

  RiesgoTrabajoDetalleState({
    this.isLoading = false,
    this.riesgoTrabajo = const [],
    this.errorMessage,
  });

  factory RiesgoTrabajoDetalleState.initial() => RiesgoTrabajoDetalleState();

  RiesgoTrabajoDetalleState copyWith({
    bool? isLoading,
    List<RiesgoTrabajo>? riesgoTrabajo,
    String? errorMessage,
    bool clearError = false,
  }) => RiesgoTrabajoDetalleState(
    isLoading: isLoading ?? this.isLoading,
    riesgoTrabajo: riesgoTrabajo ?? this.riesgoTrabajo,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}