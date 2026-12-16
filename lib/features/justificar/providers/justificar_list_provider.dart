import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/justificar/providers/justificar_repository_provider.dart';
import 'package:sgp_movil/features/registro/domain/entities/registro.dart';
import 'package:sgp_movil/features/registro/domain/repositories/registro_repository.dart';

final justificarNotifierProvider = StateNotifierProvider.autoDispose<JustificarNotifier, JustificarState>((ref)
{
  final registroRepository = ref.watch(justificarRepositoryProvider);

  return JustificarNotifier(registroRepository);
});

class JustificarNotifier extends StateNotifier<JustificarState>
{
  final RegistroRepository registroRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('RegistroProvider');

  JustificarNotifier(this.registroRepository) : super(JustificarState.initial());

  Future<void> cargarRegistros(DateTime fechaIni, DateTime fechaFin, String codigo) async 
  {
    state = state.copyWith(isLoading: true, clearError: true);
    
    final resultados = await registroRepository.getRegistro(FormatUtil.dateFormated(fechaIni), FormatUtil.dateFormated(fechaFin), codigo);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, registros: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  void setBusqueda(String value) 
  {
    state = state.copyWith(busqueda: value);
  }

}

class JustificarState
{
  final bool isLoading;
  final List<Registro> registros;
  final String? errorMessage;
  final String busqueda;

  JustificarState({
    this.isLoading = false,
    this.registros = const [],
    this.errorMessage,
    required this.busqueda,
  });

  List<Registro> get registrosFiltrados 
  {
    if(busqueda.isEmpty) return registros;

    final query = busqueda.toLowerCase();

    return registros.where((r) 
    {
      final nombreCompleto = '${r.nombreEmpleado} ${r.primerApEmpleado} ${r.segundoApEmpleado}'.toLowerCase();
      return nombreCompleto.contains(query);
    }).toList();
  }

  List<Registro> filtradasPor() => registrosFiltrados.toList();

  factory JustificarState.initial() => JustificarState(registros: [], busqueda: '');

  JustificarState copyWith({
    String? codigo,
    bool? isLoading,
    List<Registro>? registros,
    String? errorMessage,
    bool clearError = false,
    String? busqueda,
  })  => JustificarState(
    isLoading: isLoading ?? this.isLoading,
    registros: registros ?? this.registros,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    busqueda: busqueda ?? this.busqueda,
  );
}
