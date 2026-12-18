import 'package:sgp_movil/features/plantas/plantas.dart';

abstract class PlantasDatasource 
{
  Future<List<Planta>> obtenerPlantas();
}
