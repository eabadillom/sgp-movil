import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/plantas/plantas.dart';

final plantaNotifierProvider = StateNotifierProvider<PlantaNotifier, PlantaState>((ref) 
{
  final plantaRepository = ref.watch(plantasRepositoryProvider);
  
  return PlantaNotifier(plantaRepository);
});

class PlantaNotifier extends StateNotifier<PlantaState> 
{
  final PlantasRepository plantaRepository;
  final LoggerSingleton log = LoggerSingleton.getInstance('PlantaNotifier');
  bool _loaded = false;

  PlantaNotifier(this.plantaRepository) : super(PlantaState.initial());

  Future<void> loadPlantas() async
  {
    if (_loaded && state.plantas.isNotEmpty) return; 

    await cargarPlantas();

    _loaded = true;
  }

  Future<void> refreshPlantas() async
  {
    if (state.isLoading) return;

    _loaded = false;

    await cargarPlantas();
    
    _loaded = true;
  }

  Future<void> cargarPlantas() async 
  {
    log.setupLoggin();
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      clearErrorMessage: true,
    );

    final resultados = await plantaRepository.obtenerPlantas();

    switch(resultados) {
      case Success():
        state = state.copyWith(isLoading: false, plantas: resultados.data);
      case Error():
        log.logger.warning(resultados.customError.message);
        state = state.copyWith(isLoading: false, errorMessage: resultados.customError.message);
    }
  }
  
}

class PlantaState 
{
  final bool isLoading;
  final List<Planta> plantas;
  final String? errorMessage;

  PlantaState({
    this.isLoading = false,
    this.plantas = const [],
    this.errorMessage,
  });

  factory PlantaState.initial() => PlantaState();

  PlantaState copyWith({
    bool? isLoading,
    List<Planta>? plantas,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) => PlantaState(
    isLoading: isLoading ?? this.isLoading,
    plantas: plantas ?? this.plantas,
    errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
  );
}
