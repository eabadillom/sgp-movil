import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/features/incidencias/incidencias.dart';
import 'package:sgp_movil/features/login/login.dart';

final listarRepositoryProvider = Provider<IncidenciaRepository>((ref) {
  final accessToken = ref.watch(loginProvider).token?.accessToken ?? '';

  final listarRepository = IncidenciaRepositoryImpl(
    IncidenciaDatasourceImpl(accessToken: accessToken),
  );

  return listarRepository;
});
