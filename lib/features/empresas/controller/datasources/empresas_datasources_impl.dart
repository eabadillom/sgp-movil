import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/empresas/empresas.dart';

class EmpresasDatasourcesImpl extends EmpresasDatasource 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('EmpresasDatasourcesImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  EmpresasDatasourcesImpl({required this.accessToken});

  @override
  Future<List<Empresa>> obtenerEmpresas() async
  {
    log.setupLoggin();

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/empresas';
      
      final response = await httpService.dio.get(url);
      
      List<Empresa> listEmpresas = [];
      for (var planta in response.data) {
        listEmpresas.add(EmpresaMappers.jsonToEntity(planta));
      }
      return listEmpresas;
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
