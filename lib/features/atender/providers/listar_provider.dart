import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/atender/atender.dart';
import 'package:sgp_movil/features/incidencias/incidencias.dart';

final listarNotifierProvider = StateNotifierProvider.family<ListarNotifier, ListarState, String>((ref, tipo) 
{
  final incidenciaRepository = ref.watch(listarRepositoryProvider);
  return ListarNotifier(incidenciaRepository, tipo);
});

class ListarNotifier extends StateNotifier<ListarState> 
{
  final IncidenciaRepository incidenciaRepository;
  final String tipo;
  final LoggerSingleton log = LoggerSingleton.getInstance('IncidenciaProvider');

  ListarNotifier(this.incidenciaRepository, this.tipo) : super(ListarState.initial());

  Future<void> cargarInicidencias(DateTime fechaInicial, DateTime fechaFinal) async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await incidenciaRepository.getInicidencias(tipo, FormatUtil.dateFormated(fechaInicial), FormatUtil.dateFormated(fechaFinal));

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, incidencias: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  void setBusqueda(String value) {
    state = state.copyWith(busqueda: value);
  }
}

class ListarState {
  final bool isLoading;
  final List<Incidencia> incidencias;
  final String? errorMessage;
  final String busqueda;

  ListarState({
    this.isLoading = false,
    this.incidencias = const [],
    this.errorMessage,
    required this.busqueda,
  });

  List<Incidencia> get incidenciasFiltradasPorNombre 
  {
    if (busqueda.isEmpty) return incidencias;

    final query = busqueda.toLowerCase();

    return incidencias.where((r) 
    {
      final nombreCompleto = '${r.nombreSolicitante} ${r.primerApSolicitante} ${r.segundoApSolicitante}'.toLowerCase();
      return nombreCompleto.contains(query);
    }).toList();
  }

  List<Incidencia> filtradasPor(String estatus) => incidenciasFiltradasPorNombre.where((i) => i.codigoEstadoIncidencia == estatus).toList();

  factory ListarState.initial() => ListarState(incidencias: [], busqueda: '');

  ListarState copyWith({
    String? codigo,
    bool? isLoading,
    List<Incidencia>? incidencias,
    String? errorMessage,
    bool clearError = false,
    String? busqueda,
  }) => ListarState(
    isLoading: isLoading ?? this.isLoading,
    incidencias: incidencias ?? this.incidencias,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    busqueda: busqueda ?? this.busqueda,
  );
}
