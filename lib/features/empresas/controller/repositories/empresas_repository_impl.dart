import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empresas/empresas.dart';

class EmpresasRepositoryImpl extends EmpresasRepository
{
  final EmpresasDatasource datasource;

  EmpresasRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Empresa>>> obtenerEmpresas() async
  {
    try {
      final resultado = await datasource.obtenerEmpresas();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}