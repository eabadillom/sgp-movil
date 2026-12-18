import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/plantas/plantas.dart';

abstract class PlantasRepository 
{
  Future<Results<List<Planta>>> obtenerPlantas();
}
