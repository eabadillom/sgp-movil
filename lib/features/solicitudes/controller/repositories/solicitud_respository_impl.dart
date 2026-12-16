import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/solicitudes/domain/datasources/solicitud_datasource.dart';
import 'package:sgp_movil/features/solicitudes/domain/repositories/solicitud_repository.dart';

class SolicitudRespositoryImpl extends SolicitudRepository 
{
  final SolicitudDatasource datasource;
  SolicitudRespositoryImpl(this.datasource);

  @override
  Future<Results<dynamic>> obtenerSolicitud(String tipo, int id) async 
  {
    try {
      final resultado = await datasource.obtenerSolicitud(tipo, id);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
}
