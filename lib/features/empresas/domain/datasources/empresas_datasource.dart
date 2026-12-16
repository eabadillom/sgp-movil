import 'package:sgp_movil/features/empresas/empresas.dart';

abstract class EmpresasDatasource 
{
  Future<List<Empresa>> obtenerEmpresas();
}
