import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/features/login/login.dart';
import 'package:sgp_movil/features/solicitudes/solicitudes.dart';

final solicitudRepositoryProvider = Provider<SolicitudRepository>((ref) {
  final accessToken = ref.watch(loginProvider).token?.accessToken ?? '';

  final solicitudRepository = SolicitudRespositoryImpl(
    SolicicitudDatasourceImpl(accessToken: accessToken),
  );
  return solicitudRepository;
});
