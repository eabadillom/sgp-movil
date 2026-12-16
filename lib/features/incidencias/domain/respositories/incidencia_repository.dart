import 'package:sgp_movil/conf/config.dart';
import '../entities/incidencia.dart';

abstract class IncidenciaRepository 
{
  Future<Results<List<Incidencia>>> getInicidencias(String tipo, DateTime fechaInicial, DateTime fechaFinal);
  Future<Results<dynamic>> actualizarIncidencia(String baseUrl, int id, Map<String, dynamic> incidencia);
}
