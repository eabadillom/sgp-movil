import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/justificar/providers/justificar_repository_provider.dart';
import 'package:sgp_movil/features/registro/domain/entities/registro_detalle.dart';
import 'package:sgp_movil/features/registro/domain/repositories/registro_detalle_repository.dart';

final justificarDetalleProvider = StateNotifierProvider<JustificarDetalleNotifier, JustificarDetalleState>((ref) 
{
  final registroRepository = ref.watch(justificarDetalleRepositoryProvider);

  return JustificarDetalleNotifier(registroRepository);
});

class JustificarDetalleNotifier extends StateNotifier<JustificarDetalleState> 
{
  final RegistroDetalleRepository registroDetalleRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('RegistroDetalleProvider');

  JustificarDetalleNotifier(this.registroDetalleRepository) : super(JustificarDetalleState.initial());

  Future<void> cargarRegistro(int idRegistro) async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await registroDetalleRepository.registroDetalle(idRegistro);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, registroDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }

  Future<void> actualizarEstadoRegistro(int idRegistro, Map<String, dynamic> registro) async 
  {
    state = state.copyWith(isLoading: true, clearError: true);

    final resultados = await registroDetalleRepository.actualizarRegistro(idRegistro, registro);

    switch(resultados) 
    {
      case Success():
        state = state.copyWith(isLoading: false, registroDetalle: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
}

class JustificarDetalleState 
{
  final bool isLoading;
  final RegistroDetalle? registroDetalle;
  final String? errorMessage;

  JustificarDetalleState({
    this.isLoading = false,
    this.registroDetalle,
    this.errorMessage,
  });

  factory JustificarDetalleState.initial() => JustificarDetalleState();

  JustificarDetalleState copyWith({
    bool? isLoading,
    RegistroDetalle? registroDetalle,
    String? errorMessage,
    bool clearError = false,
  }) => JustificarDetalleState(
    isLoading: isLoading ?? this.isLoading,
    registroDetalle: registroDetalle ?? this.registroDetalle,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
  );
}
