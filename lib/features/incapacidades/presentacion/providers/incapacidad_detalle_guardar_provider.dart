import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/incapacidades.dart';

final incapacidadDetalleGuardarProvider = StateNotifierProvider<IncapacidadDetalleGuardarNotifier,IncapacidadDetalleGuardarState> ((ref)
{
  final incapacidadDetalleGuardarRepository = ref.watch(incapacidadDetalleRepositoryProvider);
  
  return IncapacidadDetalleGuardarNotifier(incapacidadDetalleGuardarRepository);
});

class IncapacidadDetalleGuardarNotifier extends StateNotifier<IncapacidadDetalleGuardarState>
{
  final IncapacidadDetalleRepository incapacidadDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('IncapacidadDetalleGuardarNotifier');

  IncapacidadDetalleGuardarNotifier(this.incapacidadDetalleRepository) : super(IncapacidadDetalleGuardarState.initial());

  Future<void> guardarIncapacidad(Map<String, dynamic> incapacidad) async
  {
    state = state.copyWith(isLoading: true, errorMessage: null, mostrarMensaje: false);

    final resultados = await incapacidadDetalleRepository.guardarIncapacidad(incapacidad);
    switch(resultados)
    {
      case Success():
        state = state.copyWith(isLoading: false, detalleIncapacidad: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(
          isLoading: false,
          errorMessage: resultados.customError.message,
          mostrarMensaje: true,
        );
    }
  }

  void marcarMensajeMostrado() 
  {
    state = state.copyWith(mostrarMensaje: false);
  }
}

class IncapacidadDetalleGuardarState
{
  final bool isLoading;
  final IncapacidadGuardarDetalle? detalleIncapacidad;
  final String? errorMessage;
  final bool mostrarMensaje;

  IncapacidadDetalleGuardarState({
    this.isLoading = false,
    this.detalleIncapacidad,
    this.errorMessage,
    this.mostrarMensaje = false,
  });

  factory IncapacidadDetalleGuardarState.initial() => IncapacidadDetalleGuardarState();

  IncapacidadDetalleGuardarState copyWith({
    bool? isLoading,
    IncapacidadGuardarDetalle? detalleIncapacidad,
    String? errorMessage,
    bool? mostrarMensaje,
  }) => IncapacidadDetalleGuardarState(
    isLoading: isLoading ?? this.isLoading,
    detalleIncapacidad: detalleIncapacidad ?? this.detalleIncapacidad,
    errorMessage: errorMessage,
    mostrarMensaje: mostrarMensaje ?? this.mostrarMensaje,
  );

}
