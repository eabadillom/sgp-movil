import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/login/domain/domain.dart';

abstract class CambiarContraseniaRepository 
{
  Future<Results<ControlMovil>> cambiarPalabra(String palabra);
}
