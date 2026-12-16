import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empleados/controller/controller.dart';
import 'package:sgp_movil/features/empleados/domain/domain.dart';

class EmpleadoDatasourceImpl extends EmpleadoDatasource
{
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpleadoDatasourceImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  EmpleadoDatasourceImpl({required this.accessToken});
  
  @override
  Future<List<Empleado>> getEmpleados() async
  {
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/empleados';

      final response = await httpService.dio.get(url);
      
      final List<Empleado> empleados = [];

      for (final empleado in response.data ?? []) 
      {
        empleados.add(EmpleadoMapper.jsonToEntity(empleado));
      }

      return empleados;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener la lista de empleados (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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

  @override
  Future<EmpleadoDetalle> getEmpleado(String numero) async
  {
    httpService.setAccessToken(accessToken);
    
    try{
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/empleados/$numero';

      final response = await httpService.dio.get(url);

      return EmpleadoDetalleMapper.detalleFromJson(response.data);
    } on DioException catch (e) {
      log.logger.warning('Error al obtener al empleado (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
