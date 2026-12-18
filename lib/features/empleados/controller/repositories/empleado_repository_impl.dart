import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empleados/domain/domain.dart';

class EmpleadoRepositoryImpl extends EmpleadoRepository
{
  final EmpleadoDatasource datasource;

  EmpleadoRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Empleado>>> getEmpleados() async
  {
    try {
      final resultado = await datasource.getEmpleados();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<EmpleadoDetalle>> getEmpleado(String numero) async
  {
    try {
      final resultado = await datasource.getEmpleado(numero);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}
