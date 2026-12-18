import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/solicitudes/controller/mappers/solicitud_articulo_mapper.dart';
import 'package:sgp_movil/features/solicitudes/controller/mappers/solicitud_prenda_mapper.dart';
import 'package:sgp_movil/features/solicitudes/domain/datasources/solicitud_datasource.dart';

class SolicicitudDatasourceImpl extends SolicitudDatasource 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('SolicicitudDatasourceImpl');

  final DioClient httpService = DioClient();
  final String accessToken;

  SolicicitudDatasourceImpl({required this.accessToken});

  @override
  Future<dynamic> obtenerSolicitud(String tipo, int id) async 
  {
    String contexto = Environment.obtenerUrlPorNombre('Movil');
    httpService.setAccessToken(accessToken);

    try {
      String url = '$contexto/solicitudes/$id';
      final response = await httpService.dio.get<dynamic>(url);

      switch (tipo) 
      {
        case "A":
          return SolicitudArticuloMapper.jsonToEntity(response.data);
        case "PR":
          return SolicitudPrendaMapper.jsonToEntity(response.data);
      }
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el articulo/prenda (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
