import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/login/contoller/controller.dart';
import 'package:sgp_movil/features/login/domain/domain.dart';

class CambiarContraseniaDatasourceImpl extends CambiarContraseniaDatasource 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('CambiarContraseniaDatasourceImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  CambiarContraseniaDatasourceImpl({required this.accessToken});

  @override
  Future<ControlMovil> cambiarPalabra(String palabra) async 
  {
    log.setupLoggin();

    try {
      httpService.setAccessToken(accessToken);
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/sesiones/cambiar-password';

      final response = await httpService.dio.post(url, data: {'password': palabra});

      ControlMovil controlMovil = ControlMovilMapper.jsonToEntity(response.data);

      return controlMovil;
    } on DioException catch (e) {
      log.logger.warning('Error al actualizar la contraseña (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al actualizar. Contacte con el administrador de sistemas.';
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
