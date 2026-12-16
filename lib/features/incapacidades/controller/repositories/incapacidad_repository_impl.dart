import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/domain/domain.dart';

class IncapacidadRepositoryImpl extends IncapacidadRepository
{
  final IncapacidadDatasource datasource;

  IncapacidadRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Incapacidad>>> getListIncapacidades(DateTime fechaInicial, DateTime fechaFinal) async
  {
    try {
      final resultado = await datasource.getListIncapacidades(fechaInicial, fechaFinal);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
}