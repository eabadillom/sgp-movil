import 'package:sgp_movil/features/empleados/domain/domain.dart';

abstract class EmpleadoDatasource 
{
  Future<List<Empleado>> getEmpleados();
  Future<EmpleadoDetalle> getEmpleado(String numero);
}
