import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/asistencia/asistencia.dart';

abstract class AsistenciaRepository 
{
  Future<Results<List<Empleado>>> obtenerEmpleados(DateTime fechaInicio, DateTime fechaFin, int? idPlanta, int? idEmpresa);
  Future<Results<EmpleadoDetalle>> obteneEmpleadoDetalle(DateTime fechaInicio, DateTime fechaFin, int idEmpleado);
  Future<Results<List<EstatusRegistro>>> obtenerEstatusRegistros();
}