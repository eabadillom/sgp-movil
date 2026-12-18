import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/asistencia/asistencia.dart';

final empleadoNotifierProvider = StateNotifierProvider.autoDispose<EmpleadoNotifier, EmpleadoState>((ref) 
{
  final empleadoRepository = ref.watch(empleadoListRepositoryProvider);
  
  return EmpleadoNotifier(empleadoRepository);
});

class EmpleadoNotifier extends StateNotifier<EmpleadoState>
{
  final AsistenciaRepository asistenciaRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpleadoNotifier');
  
  EmpleadoNotifier(this.asistenciaRepository) : super(EmpleadoState.initial());

  Future<void> cargarEmpleados(DateTime fechaInicio, DateTime fechaFin, int idPlanta, int idEmpresa) async 
  {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      clearErrorMessage: true,
    );

    final resultados = await asistenciaRepository.obtenerEmpleados(fechaInicio, fechaFin, idPlanta, idEmpresa);

    switch(resultados) {
      case Success():
        final empleados = List<Empleado>.of(resultados.data)..sort((a, b) 
        {
          final porNombre = a.nombre.toLowerCase().compareTo(b.nombre.toLowerCase());
          if (porNombre != 0) return porNombre;

          final porPrimerApellido = a.primerAp.toLowerCase().compareTo(b.primerAp.toLowerCase());
          if (porPrimerApellido != 0) return porPrimerApellido;

          return a.segundoAp.toLowerCase().compareTo(b.segundoAp.toLowerCase());
        });
        state = state.copyWith(isLoading: false, empleados: empleados);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  void setBusqueda(String value) 
  {
    state = state.copyWith(busqueda: value);
  }

  void limpiar() 
  {
    state = EmpleadoState.initial();
  }

}

class EmpleadoState 
{
  final bool isLoading;
  final List<Empleado> empleados;
  final String? errorMessage;
  final String busqueda;

  EmpleadoState({
    this.isLoading = false,
    this.empleados = const [],
    this.errorMessage,
    required this.busqueda,
  });

  List<Empleado> get registrosFiltrados 
  {
    if(busqueda.isEmpty) return empleados;

    final query = busqueda.toLowerCase();

    return empleados.where((r) 
    {
      final nombreCompleto = '${r.nombre} ${r.primerAp} ${r.segundoAp}'.toLowerCase();
      return nombreCompleto.contains(query);
    }).toList();
  }

  List<Empleado> filtradasPor() => registrosFiltrados.toList();

  factory EmpleadoState.initial() => EmpleadoState(empleados: [], busqueda: '');

  EmpleadoState copyWith({
    bool? isLoading,
    List<Empleado>? empleados,
    String? errorMessage,
    String? busqueda,
    bool clearErrorMessage = false,
  }) => EmpleadoState(
    isLoading: isLoading ?? this.isLoading,
    empleados: empleados ?? this.empleados,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
    busqueda: busqueda ?? this.busqueda,
  );
}
