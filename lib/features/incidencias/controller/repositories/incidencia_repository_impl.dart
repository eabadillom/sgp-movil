import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incidencias/domain/datasources/incidencia_datasource.dart';
import 'package:sgp_movil/features/incidencias/domain/entities/incidencia.dart';
import 'package:sgp_movil/features/incidencias/domain/respositories/incidencia_repository.dart';

class IncidenciaRepositoryImpl extends IncidenciaRepository {
  final IncidenciaDatasource datasource;

  IncidenciaRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Incidencia>>> getInicidencias(String tipo, DateTime fechaInicial, DateTime fechaFinal) async
  {
    try {
      final resultado = await datasource.getIncidencias(tipo, fechaInicial, fechaFinal);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<dynamic>> actualizarIncidencia(String baseUrl, int id, Map<String, dynamic> incidencia) async
  {
    try {
      final resultado = await datasource.actualizarIncidencia(baseUrl, id, incidencia);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
}
