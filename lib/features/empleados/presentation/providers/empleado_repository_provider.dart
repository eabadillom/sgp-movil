import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sgp_movil/features/empleados/controller/controller.dart';
import 'package:sgp_movil/features/empleados/domain/domain.dart';
import 'package:sgp_movil/features/login/presentation/providers/provider.dart';

final empleadoRepositoryProvider = Provider<EmpleadoRepository> ((ref)
{
  final accessToken = ref.watch(loginProvider).token?.accessToken ?? '';

  final empleadoRepository = EmpleadoRepositoryImpl(EmpleadoDatasourceImpl(accessToken: accessToken));

  return empleadoRepository;
});

final empleadoDetalleRepositoryProvider = Provider<EmpleadoRepository> ((ref)
{
  final accessToken = ref.watch(loginProvider).token?.accessToken ?? '';

  final empleadoRepository = EmpleadoRepositoryImpl(EmpleadoDatasourceImpl(accessToken: accessToken));

  return empleadoRepository;
});
