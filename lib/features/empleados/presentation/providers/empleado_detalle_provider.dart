import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empleados/empleados.dart';

final empleadoDetalleProvider = StateNotifierProvider<EmpleadoDetalleNotifier, EmpleadoDetalleState> ((ref)
{ 
  final empleadosRepository = ref.watch(empleadoDetalleRepositoryProvider);
  
  return EmpleadoDetalleNotifier(empleadosRepository);
});

class EmpleadoDetalleNotifier extends StateNotifier<EmpleadoDetalleState>
{
  final EmpleadoRepository empleadoRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpleadoDetalleNotifier');

  EmpleadoDetalleNotifier(this.empleadoRepository) : super(EmpleadoDetalleState.initial());

  Future<void> obtenerEmpleado(String numero) async
  {
    state = EmpleadoDetalleState(isLoading: true);

    final resultados = await empleadoRepository.getEmpleado(numero);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, empleado: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class EmpleadoDetalleState
{
  final bool isLoading;
  final EmpleadoDetalle? empleado;
  final String? errorMessage;

  EmpleadoDetalleState({
    this.isLoading = false,
    this.empleado,
    this.errorMessage,
  });

  factory EmpleadoDetalleState.initial() => EmpleadoDetalleState();

  EmpleadoDetalleState copyWith({
    bool? isLoading,
    EmpleadoDetalle? empleado,
    String? errorMessage,
  }) => EmpleadoDetalleState(
    isLoading: isLoading ?? this.isLoading,
    empleado: empleado ?? this.empleado,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
