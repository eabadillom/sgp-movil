import 'package:sgp_movil/conf/config.dart';

import '../entities/registro_detalle.dart';

abstract class RegistroDetalleRepository 
{
  Future<Results<RegistroDetalle>> registroDetalle(int idRegistro);
  Future<Results<RegistroDetalle>> actualizarRegistro(int id, Map<String, dynamic> registro);
}
