import 'package:sgp_movil/conf/config.dart';

abstract class SolicitudRepository 
{
  Future<Results<dynamic>> obtenerSolicitud(String tipo, int id);
}
