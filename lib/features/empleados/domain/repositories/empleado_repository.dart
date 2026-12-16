import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empleados/domain/domain.dart';

abstract class EmpleadoRepository 
{
  Future<Results<List<Empleado>>> getEmpleados();
  Future<Results<EmpleadoDetalle>> getEmpleado(String numero);
}
