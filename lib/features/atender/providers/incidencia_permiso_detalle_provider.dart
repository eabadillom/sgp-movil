import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/atender/atender.dart';
import 'package:sgp_movil/features/incidencias/incidencias.dart';

final incidenciaPermisoDetalleProvider = StateNotifierProvider.autoDispose<IncidenciaPermisoDetalleNotifier, IncidenciaPermisoDetalleState>((ref) 
{
  final incidenciaPermisoDetalleRepository = ref.watch(incidenciaPermisoDetalleRepositoryProvider);
  
  return IncidenciaPermisoDetalleNotifier(incidenciaPermisoDetalleRepository);
});

class IncidenciaPermisoDetalleNotifier extends StateNotifier<IncidenciaPermisoDetalleState> 
{
  final IncidenciaPermisoDetalleRepository incidenciaPermisoDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('IncidenciaPermisoDetalleNotifier');

  IncidenciaPermisoDetalleNotifier(this.incidenciaPermisoDetalleRepository) : super(IncidenciaPermisoDetalleState.initial());

  Future<void> obtenerIncidenciaPermiso(int idIncidencia) async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incidenciaPermisoDetalleRepository.obtenerIncidenciaPermiso(idIncidencia);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, incidenciaPermisoDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  Future<void> actualizarIncidenciaPermiso(int idIncidencia, Map<String, dynamic> incidencia) async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incidenciaPermisoDetalleRepository.actualizarIncidenciaPermiso(idIncidencia, incidencia);
    
    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, incidenciaPermisoDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class IncidenciaPermisoDetalleState 
{
  final bool isLoading;
  final IncidenciaPermisoDetalle? incidenciaPermisoDetalle;
  final String? errorMessage;

  IncidenciaPermisoDetalleState({
    this.isLoading = false,
    this.incidenciaPermisoDetalle,
    this.errorMessage,
  });

  factory IncidenciaPermisoDetalleState.initial() => IncidenciaPermisoDetalleState();

  IncidenciaPermisoDetalleState copyWith({
    bool? isLoading,
    IncidenciaPermisoDetalle? incidenciaPermisoDetalle,
    String? errorMessage,
    bool clearError = false,
  }) => IncidenciaPermisoDetalleState(
    isLoading: isLoading ?? this.isLoading,
    incidenciaPermisoDetalle: incidenciaPermisoDetalle ?? this.incidenciaPermisoDetalle,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}
