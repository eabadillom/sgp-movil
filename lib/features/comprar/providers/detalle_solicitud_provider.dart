import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/comprar/comprar.dart';
import 'package:sgp_movil/features/incidencias/incidencias.dart';
import 'package:sgp_movil/features/solicitudes/solicitudes.dart';

final solicitudNotifierProvider = StateNotifierProvider.autoDispose<DetalleSolicitudNotifier, DetalleSolicitudState>((ref) 
{
  final solicitudRepository = ref.watch(solicitudRepositoryProvider);
  final incidenciaRepository = ref.watch(incidenciaRepositoryProvider);

  return DetalleSolicitudNotifier(solicitudRepository, incidenciaRepository);
});

class DetalleSolicitudNotifier extends StateNotifier<DetalleSolicitudState> 
{
  final SolicitudRepository solicitudRepository;
  final IncidenciaRepository incidenciaRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('SolicitudNotifier');

  DetalleSolicitudNotifier(this.solicitudRepository, this.incidenciaRepository) : super(DetalleSolicitudState.initial());

  Future<void> obtenerSolicitud(String tipo, int id) async 
  {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final resultados = await solicitudRepository.obtenerSolicitud(tipo, id);
    
    switch(resultados) {
      case Success():
        SolicitudDetalle solicitud;

        if (tipo == "A") {
          solicitud = SolicitudArticuloDetalle(resultados.data as SolicitudArticulo);
        } else if (tipo == "PR") {
          solicitud = SolicitudPrendaDetalle(resultados.data as SolicitudPrenda);
        } else {
          throw Exception("Tipo de solicitud no reconocido.");
        }

        state = state.copyWith(isLoading: false, solicitud: solicitud);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  Future<void> actualizarSolicitud({required int id, required String numeroRevisor, required String codigoEstadoIncidencia, String? motivoRechazo,}) async 
  {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final Map<String, dynamic> incidencia = {
      'codigoEstadoIncidencia': codigoEstadoIncidencia,
      'numeroRevisor': numeroRevisor,
      if (motivoRechazo != null && motivoRechazo.isNotEmpty)
        'motivoRechazo': motivoRechazo,
    };

    final resultados = await incidenciaRepository.actualizarIncidencia('solicitudes', id, incidencia);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class DetalleSolicitudState {
  final bool isLoading;
  final SolicitudDetalle? solicitud;
  final String? errorMessage;

  DetalleSolicitudState({
    this.isLoading = false,
    this.solicitud,
    this.errorMessage,
  });

  factory DetalleSolicitudState.initial() => DetalleSolicitudState();

  DetalleSolicitudState copyWith({
    bool? isLoading,
    SolicitudDetalle? solicitud,
    String? errorMessage,
  }) {
    return DetalleSolicitudState(
      isLoading: isLoading ?? this.isLoading,
      solicitud: solicitud ?? this.solicitud,
      errorMessage: errorMessage,
    );
  }
}

sealed class SolicitudDetalle {}

class SolicitudArticuloDetalle extends SolicitudDetalle {
  final SolicitudArticulo data;
  SolicitudArticuloDetalle(this.data);
}

class SolicitudPrendaDetalle extends SolicitudDetalle {
  final SolicitudPrenda data;
  SolicitudPrendaDetalle(this.data);
}
