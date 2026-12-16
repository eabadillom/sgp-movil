import 'package:sgp_movil/features/empleados/domain/domain.dart';

class EmpleadoMapper 
{
  static jsonToEntity(Map<String, dynamic> json) => Empleado(
    id: json['id'], 
    nombre: json['nombre'], 
    primerApellido: json['primerApellido'], 
    segundoApellido: json['segundoApellido'],
  );
}