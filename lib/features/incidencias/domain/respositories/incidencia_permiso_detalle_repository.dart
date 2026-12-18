import 'package:sgp_movil/conf/config.dart';

import '../entities/incidencia_permiso_detalle.dart';

abstract class IncidenciaPermisoDetalleRepository 
{
  Future<Results<IncidenciaPermisoDetalle>> obtenerIncidenciaPermiso(int idIncidencia);
  Future<Results<IncidenciaPermisoDetalle>> actualizarIncidenciaPermiso(int idIncidencia, Map<String, dynamic> incidencia);
}