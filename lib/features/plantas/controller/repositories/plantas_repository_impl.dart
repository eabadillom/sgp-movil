import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/plantas/plantas.dart';

class PlantasRepositoryImpl extends PlantasRepository
{
  final PlantasDatasource datasource;

  PlantasRepositoryImpl(this.datasource);

  @override
  Future<Results<List<Planta>>> obtenerPlantas() async
  {
    try {
      final resultado = await datasource.obtenerPlantas();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}