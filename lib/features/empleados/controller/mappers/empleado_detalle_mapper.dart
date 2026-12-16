import 'package:sgp_movil/features/empleados/domain/domain.dart';

class EmpleadoDetalleMapper 
{
  static EmpleadoDetalle detalleFromJson(Map<String, dynamic> json) {
    return EmpleadoDetalle(
      id: json['id'] as int, 
      nombre: json['nombre'] as String, 
      primerApellido: json['primerApellido'] as String, 
      segundoApellido: json['segundoApellido'] as String, 
      numero: json['numero'] as String, 
      puesto: json['puesto'] as String);
  }
}
