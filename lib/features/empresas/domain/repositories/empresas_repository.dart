import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empresas/empresas.dart';

abstract class EmpresasRepository 
{
  Future<Results<List<Empresa>>> obtenerEmpresas();
}
