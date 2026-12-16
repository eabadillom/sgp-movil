import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incidencias/domain/domain.dart';
import 'package:sgp_movil/features/incidencias/controller/controller.dart';

class IncidenciaPermisoDetalleDatasourceImpl extends IncidenciaPermisoDetalleDatasource 
{
  final DioClient httpService = DioClient();
  final LoggerSingleton log = LoggerSingleton.getInstance('IncidenciaPermisoDetalleDatasourceImpl');
  final String accessToken;

  IncidenciaPermisoDetalleDatasourceImpl({required this.accessToken});

  @override
  Future<IncidenciaPermisoDetalle> actualizarIncidenciaPermiso(int idIncidencia, Map<String, dynamic> incidencia) async 
  {
    httpService.setAccessToken(accessToken);
    try {
      final String method = 'PATCH';
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      final String url = '$contexto/incidencias/$idIncidencia';
      
      final response = await httpService.dio.request(url, data: incidencia, options: Options(method: method));
      
      return IncidenciaPermisoDetalleMapper.jsonToEntity(response.data);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
        throw ConnectionTimeoutException();
      }

      if (e.type == DioExceptionType.unknown) {
        log.logger.warning('Error desconocido: $e');
        throw NetworkException();
      }

      if (e.response?.statusCode == 401) {
        log.logger.warning('Token invalido: $e');
        throw InvalidTokenException();
      }
      
      log.logger.warning('Error interno: $e');
      throw ServerException();
    }
  }

  @override
  Future<IncidenciaPermisoDetalle> obtenerIncidenciaPermiso(int idIncidencia) async 
  {
    httpService.setAccessToken(accessToken);
    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/incidencias/$idIncidencia';
      final response = await httpService.dio.get(url);
      
      return IncidenciaPermisoDetalleMapper.jsonToEntity(response.data);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.receiveTimeout) {
        throw ConnectionTimeoutException();
      }

      if (e.type == DioExceptionType.unknown) {
        log.logger.warning('Error desconocido: $e');
        throw NetworkException();
      }

      if (e.response?.statusCode == 401) {
        log.logger.warning('Token invalido: $e');
        throw InvalidTokenException();
      }
      
      log.logger.warning('Error interno: $e');
      throw ServerException();
    }
  }
}
