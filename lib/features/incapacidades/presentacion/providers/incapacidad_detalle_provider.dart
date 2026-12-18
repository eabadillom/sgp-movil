import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/incapacidades.dart';

final incapacidadDetalleProvider = StateNotifierProvider<IncapacidadDetalleNotifier, IncapacidadDetalleState> ((ref)
{ 
  final incapacidadDetalleRepository = ref.watch(incapacidadDetalleRepositoryProvider);
  return IncapacidadDetalleNotifier(incapacidadDetalleRepository);
});

class IncapacidadDetalleNotifier extends StateNotifier<IncapacidadDetalleState>
{
  final IncapacidadDetalleRepository incapacidadDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('IncapacidadDetalleNotifier');
  
  IncapacidadDetalleNotifier(this.incapacidadDetalleRepository) : super(IncapacidadDetalleState.initial());
  
  Future<void> obtenerIncapacidad(int idIncapacidad) async
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incapacidadDetalleRepository.getIncapacidad(idIncapacidad);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, incapacidadDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  Future<void> cancelarIncapacidad(String numeroUsuario, Map<String, dynamic> incapacidad) async
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incapacidadDetalleRepository.cancelarIncapacidad(numeroUsuario, incapacidad);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, incapacidadDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

}

class IncapacidadDetalleState
{
  final bool isLoading;
  final IncapacidadDetalle? incapacidadDetalle;
  final String? errorMessage;

  IncapacidadDetalleState({
    this.isLoading = false,
    this.incapacidadDetalle,
    this.errorMessage,
  });

  factory IncapacidadDetalleState.initial() => IncapacidadDetalleState();

  IncapacidadDetalleState copyWith({
    bool? isLoading,
    IncapacidadDetalle? incapacidadDetalle,
    String? errorMessage,
    bool clearError = false,
  }) => IncapacidadDetalleState(
    isLoading: isLoading ?? this.isLoading,
    incapacidadDetalle: incapacidadDetalle ?? this.incapacidadDetalle,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );

}
