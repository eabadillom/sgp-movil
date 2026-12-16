import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incidencias/controller/controller.dart';
import 'package:sgp_movil/features/incidencias/domain/datasources/incidencia_datasource.dart';
import 'package:sgp_movil/features/incidencias/domain/entities/incidencia.dart';

class IncidenciaDatasourceImpl extends IncidenciaDatasource 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('IncidenciaDatasourceImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  IncidenciaDatasourceImpl({required this.accessToken});

  @override
  Future<List<Incidencia>> getIncidencias(String tipo, DateTime fechaInicial, DateTime fechaFinal) async 
  {
    httpService.setAccessToken(accessToken);

    try {
      String fechaI = FormatUtil.stringToISO(fechaInicial);
      String fechaF = FormatUtil.stringToISO(fechaFinal);
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/incidencias';

      final response = await httpService.dio.get<List>(url, queryParameters: {'tipo': tipo, 'fechaIni': fechaI, 'fechaFin': fechaF});

      final List<Incidencia> incidencias = [];

      for (final incidencia in response.data ?? []) {
        incidencias.add(IncidenciaMapper.jsonToEntity(incidencia));
      }
      return incidencias;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el listado de incidencias (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algun problema al obtener la informacion. Contacte con el administrador de sistemas.';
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
  Future<dynamic> actualizarIncidencia(String baseUrl, int id, Map<String, dynamic> incidencia) async 
  {
    httpService.setAccessToken(accessToken);

    try {
      final String method = 'PATCH';
      baseUrl = Environment.obtenerUrlPorNombre('Movil');
      String url = '$baseUrl/solicitudes/$id';
      log.logger.info('URL: $url');
      log.logger.info('Incidencia: ${incidencia.toString()}');
      final response = httpService.dio.request(url, data: incidencia, options: Options(method: method));
      return response;
    } on DioException catch (e) {
      log.logger.warning('Error al actualizar la incidencia (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algun problema al actualizar la incidencia. Contacte con el administrador de sistemas.';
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
