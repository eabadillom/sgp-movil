import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/asistencia/asistencia.dart';

final empleadoDetalleNotifierProvider = StateNotifierProvider.autoDispose<EmpleadoDetalleNotifier, EmpleadoDetalleState>((ref) 
{
  final empleadoRepository = ref.watch(empleadoDetalleRepositoryProvider);
  
  return EmpleadoDetalleNotifier(empleadoRepository);
});

class EmpleadoDetalleNotifier extends StateNotifier<EmpleadoDetalleState>
{
  final AsistenciaRepository asistenciaRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpleadoDetalleNotifier');

  EmpleadoDetalleNotifier(this.asistenciaRepository) : super (EmpleadoDetalleState.initial());

  Future<void> obtenerEmpleadoDetalle(DateTime fechaInicio, DateTime fechaFin, int idEmpleado) async
  {
    state = state.copyWith(isLoading: true, clearErrorMessage: true);

    final resultados = await asistenciaRepository.obteneEmpleadoDetalle(fechaInicio, fechaFin, idEmpleado);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, empleadoDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

}

class EmpleadoDetalleState 
{
  final bool isLoading;
  final EmpleadoDetalle? empleadoDetalle;
  final String? errorMessage;

  EmpleadoDetalleState({
    this.isLoading = false,
    this.empleadoDetalle,
    this.errorMessage,
  });

  factory EmpleadoDetalleState.initial() => EmpleadoDetalleState();

  EmpleadoDetalleState copyWith({
    bool? isLoading,
    EmpleadoDetalle? empleadoDetalle,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) => EmpleadoDetalleState(
    isLoading: isLoading ?? this.isLoading,
    empleadoDetalle: empleadoDetalle ?? this.empleadoDetalle,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
  );
}