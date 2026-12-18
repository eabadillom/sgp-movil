import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/asistencia/asistencia.dart';

class AsistenciaDatasourceImpl implements AsistenciaDatasource
{
  final LoggerSingleton log = LoggerSingleton.getInstance('AsistenciaDatasourceImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  AsistenciaDatasourceImpl({required this.accessToken});

  @override
  Future<List<Empleado>> obtenerEmpleados(DateTime fechaInicio, DateTime fechaFin, int? idPlanta, int? idEmpresa) async
  {
    log.setupLoggin();
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/asistencias/por-empresa-planta';

      final response = await httpService.dio.get<List>(url, queryParameters: {'fechaInicio': FormatUtil.stringToISO(fechaInicio), 'fechaFin': FormatUtil.stringToISO(fechaFin), 'idPlanta': idPlanta, 'idEmpresa': idEmpresa});
      
      List<Empleado> listEmpleados = [];

      for (final empleado in response.data ?? []) {
        listEmpleados.add(EmpleadoMapper.jsonToEntity(empleado));
      }

      return listEmpleados;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener los empleados con asistencia (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
  Future<EmpleadoDetalle> obteneEmpleadoDetalle(DateTime fechaInicio, DateTime fechaFin, int idEmpleado) async
  {
    log.setupLoggin();
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/asistencias/$idEmpleado/empleado';

      final response = await httpService.dio.get(url, queryParameters: {'fechaInicio': FormatUtil.stringToISO(fechaInicio), 'fechaFin': FormatUtil.stringToISO(fechaFin)});
      
      EmpleadoDetalle empleado = EmpleadoDetalleMapper.detalleFromJson(response.data);

      return empleado;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el detalle de la asistencia del empleado (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
  Future<List<EstatusRegistro>> obtenerEstatusRegistros() async
  {
    log.setupLoggin();
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/asistencias/estatus';

      final response = await httpService.dio.get(url);
      
      List<EstatusRegistro> listEstatusRegistro = [];
      
      for (final estatusRegistro in response.data ?? []) {
        listEstatusRegistro.add(EstatusRegistroMapper.fromJson(estatusRegistro));
      }

      return listEstatusRegistro;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el tipo de riesgo (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
