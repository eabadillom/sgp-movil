import 'package:sgp_movil/features/empleados/domain/domain.dart';

abstract class EmpleadoRepository 
{
  Future<List<Empleado>> getEmpleados();
  Future<EmpleadoDetalle> getEmpleado(String numero);
}
