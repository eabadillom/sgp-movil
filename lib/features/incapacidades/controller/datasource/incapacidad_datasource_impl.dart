import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/controller/controller.dart';
import 'package:sgp_movil/features/incapacidades/domain/domain.dart';

class IncapacidadDatasourceImpl extends IncapacidadDatasource
{
  final LoggerSingleton log = LoggerSingleton.getInstance('IncapacidadDatasourceImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  IncapacidadDatasourceImpl({required this.accessToken});

  @override
  Future<List<Incapacidad>> getListIncapacidades(DateTime fechaInicial, DateTime fechaFinal) async
  {
    httpService.setAccessToken(accessToken);
    
    try {
      String fechaI = FormatUtil.stringToISO(fechaInicial);
      String fechaF = FormatUtil.stringToISO(fechaFinal);
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url =  '$contexto/incapacidades';

      final response = await httpService.dio.get<List>(url, queryParameters: {'fechaIni': fechaI, 'fechaFin': fechaF});

      final List<Incapacidad> incapacidades = [];

      for(final incapacidad in response.data ?? []){
        incapacidades.add(IncapacidadMapper.jsonToEntity(incapacidad));
      }

      return incapacidades;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el listado de empresas (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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