import "package:sgp_movil/conf/config.dart";

import "../domain.dart";

abstract class IncapacidadRepository 
{
  Future<Results<List<Incapacidad>>> getListIncapacidades(DateTime fechaInicial, DateTime fechaFinal);
}