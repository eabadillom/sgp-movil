import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/asistencia/asistencia.dart';

class AsistenciaRepositoryImpl extends AsistenciaRepository
{
  final AsistenciaDatasource datasource;

  AsistenciaRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Empleado>>> obtenerEmpleados(DateTime fechaInicio, DateTime fechaFin, int? idPlanta, int? idEmpresa) async
  {
    try {
      final resultado = await datasource.obtenerEmpleados(fechaInicio, fechaFin, idPlanta, idEmpresa);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<EmpleadoDetalle>> obteneEmpleadoDetalle(DateTime fechaInicio, DateTime fechaFin, int idEmpleado) async
  {
    try {
      final resultado = await datasource.obteneEmpleadoDetalle(fechaInicio, fechaFin, idEmpleado);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<List<EstatusRegistro>>> obtenerEstatusRegistros() async
  {
    try {
      final resultado = await datasource.obtenerEstatusRegistros();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}
