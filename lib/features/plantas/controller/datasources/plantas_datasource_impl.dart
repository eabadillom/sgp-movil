import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/plantas/plantas.dart';

class PlantasDatasourceImpl implements PlantasDatasource 
{
  final DioClient httpService = DioClient();
  final LoggerSingleton log = LoggerSingleton.getInstance('PlantasDatasourceImpl');
  final String accessToken;

  PlantasDatasourceImpl({required this.accessToken});

  @override
  Future<List<Planta>> obtenerPlantas() async 
  {
    log.setupLoggin();

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/plantas';
      
      final response = await httpService.dio.get(url);
      
      List<Planta> listPlantas = [];
      for (var planta in response.data) {
        listPlantas.add(PlantaMappers.jsonToEntity(planta));
      }
      return listPlantas;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el listado de plantas (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al obtener la información. Contacte con el administrador de sistemas.';
          log.logger.warning('Error $statusCode: $mensaje');
        throw SGPMovilException(mensaje);
        case DioExceptionType.cancel:
          throw SGPMovilException('La petición fue cancelada');
        case DioExceptionType.connectionError:
          throw NetworkException();
        default:
          throw ServerException();
      }
    }
  }

}
