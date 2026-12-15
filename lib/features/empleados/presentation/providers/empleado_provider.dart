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
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final empleados = await empleadoRepository.getEmpleados();

      state = state.copyWith(
        isLoading: false,
        empleados: empleados,
      );

    }catch (e, stack) {
      log.logger.severe('Error al cargar el registro', e, stack);

      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudo cargar el registro',
      );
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
  }) => EmpleadoState(
    isLoading: isLoading ?? this.isLoading,
    empleados: empleados ?? this.empleados,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
