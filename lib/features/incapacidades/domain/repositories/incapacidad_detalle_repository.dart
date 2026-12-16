import "package:sgp_movil/conf/config.dart";
import "../domain.dart";

abstract class IncapacidadDetalleRepository 
{
  Future<Results<IncapacidadDetalle>> getIncapacidad(int idIncapacidad);
  Future<Results<IncapacidadDetalle>> cancelarIncapacidad(String numeroUsuario, Map<String, dynamic> incapacidad);
  Future<Results<List<TipoIncapacidad>>> getTipoIncapacidad();
  Future<Results<List<ControlIncapacidad>>> getControlIncapacidad();
  Future<Results<List<RiesgoTrabajo>>> getRiesgoTrabajo();
  Future<Results<List<TipoRiesgo>>> getTipoRiesgo();
  Future<Results<IncapacidadGuardarDetalle>> guardarIncapacidad(Map<String, dynamic> incapacidad);
}