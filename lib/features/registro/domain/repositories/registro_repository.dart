import 'package:sgp_movil/conf/config.dart';

import '../entities/registro.dart';

abstract class RegistroRepository 
{
  Future<Results<List<Registro>>> getRegistro(DateTime fechaIni, DateTime fechaFin, String codigo);
}
