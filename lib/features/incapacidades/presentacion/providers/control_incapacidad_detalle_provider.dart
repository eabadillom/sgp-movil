import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/incapacidades.dart';

final controlIncapacidadProvider = StateNotifierProvider<ControlIncapacidadDetalleNotifier, ControlIncapacidadDetalleState> ((ref)
{
  final controlIncapacidadRepository = ref.watch(incapacidadDetalleRepositoryProvider);

  return ControlIncapacidadDetalleNotifier(controlIncapacidadRepository);
});

class ControlIncapacidadDetalleNotifier extends StateNotifier<ControlIncapacidadDetalleState>
{
  final IncapacidadDetalleRepository incapacidadDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('ControlIncapacidadDetalleNotifier');

  ControlIncapacidadDetalleNotifier(this.incapacidadDetalleRepository) : super(ControlIncapacidadDetalleState.initial());

  Future<void> obtenerControlIncapacidad() async
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incapacidadDetalleRepository.getControlIncapacidad();

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, controlIncapacidad: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

}

class ControlIncapacidadDetalleState
{
  final bool isLoading;
  final List<ControlIncapacidad> controlIncapacidad;
  final String? errorMessage;

  ControlIncapacidadDetalleState({
    this.isLoading = false,
    this.controlIncapacidad = const [],
    this.errorMessage,
  });

  factory ControlIncapacidadDetalleState.initial() => ControlIncapacidadDetalleState();

  ControlIncapacidadDetalleState copyWith({
    bool? isLoading,
    List<ControlIncapacidad>? controlIncapacidad,
    String? errorMessage,
    bool clearError = false,
  }) => ControlIncapacidadDetalleState(
    isLoading: isLoading ?? this.isLoading,
    controlIncapacidad: controlIncapacidad ?? this.controlIncapacidad,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}
