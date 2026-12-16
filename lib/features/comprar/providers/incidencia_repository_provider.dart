import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/features/incidencias/incidencias.dart';
import 'package:sgp_movil/features/login/login.dart';

final incidenciaRepositoryProvider = Provider<IncidenciaRepository>((ref) {
  final accessToken = ref.watch(loginProvider).token?.accessToken ?? '';

  final incidenciaRepository = IncidenciaRepositoryImpl(
    IncidenciaDatasourceImpl(accessToken: accessToken),
  );
  return incidenciaRepository;
});
