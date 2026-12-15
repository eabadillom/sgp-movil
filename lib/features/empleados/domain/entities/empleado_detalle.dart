import 'package:sgp_movil/features/empleados/domain/domain.dart';

class EmpleadoDetalle extends Empleado 
{
  final String numero;
  final String puesto;

  EmpleadoDetalle({
    required super.id,
    required super.nombre,
    required super.primerApellido,
    required super.segundoApellido,
    required this.numero,
    required this.puesto,
  });

}
