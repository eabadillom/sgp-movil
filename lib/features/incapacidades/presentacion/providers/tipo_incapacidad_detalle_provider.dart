import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/incapacidades.dart';

final tipoIncapacidadDetalleProvider = StateNotifierProvider<TipoIncapacidadDetalleNotifier, TipoIncapacidadDetalleState> ((ref)
{ 
  final empleadoDetalleRepository = ref.watch(incapacidadDetalleRepositoryProvider);
  
  return TipoIncapacidadDetalleNotifier(empleadoDetalleRepository);
});

class TipoIncapacidadDetalleNotifier extends StateNotifier<TipoIncapacidadDetalleState>
{
  final IncapacidadDetalleRepository incapacidadDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('TipoIncapacidadDetalleNotifier');

  TipoIncapacidadDetalleNotifier(this.incapacidadDetalleRepository) : super(TipoIncapacidadDetalleState.initial());
  
  Future<void> obtenerTipoIncapacidades() async
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incapacidadDetalleRepository.getTipoIncapacidad();

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, tipoIncapacidad: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class TipoIncapacidadDetalleState
{
  final bool isLoading;
  final List<TipoIncapacidad> tipoIncapacidad;
  final String? errorMessage;

  TipoIncapacidadDetalleState({
    this.isLoading = false,
    this.tipoIncapacidad = const [],
    this.errorMessage,
  });

  factory TipoIncapacidadDetalleState.initial() => TipoIncapacidadDetalleState();

  TipoIncapacidadDetalleState copyWith({
    bool? isLoading,
    List<TipoIncapacidad>? tipoIncapacidad,
    String? errorMessage,
    bool clearError = false,
  }) => TipoIncapacidadDetalleState(
    isLoading: isLoading ?? this.isLoading,
    tipoIncapacidad: tipoIncapacidad ?? this.tipoIncapacidad,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}