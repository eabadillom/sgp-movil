import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/registro/domain/domain.dart';
import 'package:sgp_movil/features/registro/controller/controller.dart';

class RegistroDetalleDatasourceImpl extends RegistroDetalleDatasource 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('RegistroDetalleDatasourceImpl',);
  final DioClient httpService = DioClient();
  final String accessToken;

  RegistroDetalleDatasourceImpl({required this.accessToken});

  @override
  Future<RegistroDetalle> actualizarRegistro(int id, Map<String, dynamic> registro) async 
  {
    httpService.setAccessToken(accessToken);
    try {
      final String method = 'PATCH';
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      final String url = '$contexto/asistencias/$id';

      final response = await httpService.dio.request(url, data: registro, options: Options(method: method));

      return RegistroDetalleMapper.jsonToEntity(response.data);
    } on DioException catch (e) {
      log.logger.warning('Error al actualizar el registro de asistencia (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al actualizar el registro. Contacte con el administrador de sistemas.';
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

  @override
  Future<RegistroDetalle> registroDetalle(int id) async 
  {
    httpService.setAccessToken(accessToken);
    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/asistencias/$id';
      final response = await httpService.dio.get(url);
      return RegistroDetalleMapper.jsonToEntity(response.data);
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el detalle del registro (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al obtener la informacion. Contacte con el administrador de sistemas.';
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
