import 'package:sgp_movil/features/empleados/domain/domain.dart';

class EmpleadoRepositoryImpl extends EmpleadoRepository
{
  final EmpleadoDatasource datasource;

  EmpleadoRepositoryImpl(this.datasource);

  @override
  Future<List<Empleado>> getEmpleados() 
  {    
    return datasource.getEmpleados();
  }

  @override
  Future<EmpleadoDetalle> getEmpleado(String numero) 
  {
    return datasource.getEmpleado(numero);
  }

}
