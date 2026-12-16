import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empleados/domain/domain.dart';
import 'package:sgp_movil/features/empleados/presentation/presentation.dart';

final empleadosProvider = StateNotifierProvider<EmpleadoNotifier, EmpleadoState> ((ref)
{ 
  final empleadosRepository = ref.watch(empleadoRepositoryProvider);
  
  return EmpleadoNotifier(empleadosRepository);
});

class EmpleadoNotifier extends StateNotifier<EmpleadoState>
{
  final EmpleadoRepository empleadoRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpleadoDetalleNotifier');
  
  EmpleadoNotifier(this.empleadoRepository) : super(EmpleadoState.initial());
  
  Future<void> obtenerEmpleados() async
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await empleadoRepository.getEmpleados();

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, empleados: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class EmpleadoState
{
  final bool isLoading;
  final List<Empleado> empleados;
  final String? errorMessage;

  EmpleadoState({
    this.isLoading = false,
    this.empleados = const [],
    this.errorMessage,
  });

  factory EmpleadoState.initial() => EmpleadoState();

  EmpleadoState copyWith({
    bool? isLoading,
    List<Empleado>? empleados,
    String? errorMessage,
    bool clearError = false,
  }) => EmpleadoState(
    isLoading: isLoading ?? this.isLoading,
    empleados: empleados ?? this.empleados,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}
