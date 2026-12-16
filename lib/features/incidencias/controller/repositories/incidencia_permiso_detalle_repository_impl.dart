import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incidencias/domain/domain.dart';

class IncidenciaPermisoDetalleRepositoryImpl extends IncidenciaPermisoDetalleRepository
{
  final IncidenciaPermisoDetalleDatasource datasource;

  IncidenciaPermisoDetalleRepositoryImpl(this.datasource);

  @override
  Future<Results<IncidenciaPermisoDetalle>> obtenerIncidenciaPermiso(int idIncidencia) async 
  {
    try {
      final resultado = await datasource.obtenerIncidenciaPermiso(idIncidencia);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<IncidenciaPermisoDetalle>> actualizarIncidenciaPermiso(int idIncidencia, Map<String, dynamic> incidencia) async
  {
    try {
      final resultado = await datasource.actualizarIncidenciaPermiso(idIncidencia, incidencia);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}