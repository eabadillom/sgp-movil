import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/registro/domain/domain.dart';

class RegistroRepositoryImpl extends RegistroRepository
{
  final RegistroDatasource datasource;

  RegistroRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Registro>>> getRegistro(DateTime fechaIni, DateTime fechaFin, String codigo) async
  {
    try {
      final resultado = await datasource.getRegistro(fechaIni, fechaFin, codigo);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}
