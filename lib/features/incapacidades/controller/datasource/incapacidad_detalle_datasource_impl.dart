import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/controller/controller.dart';
import 'package:sgp_movil/features/incapacidades/domain/domain.dart';

class IncapacidadDetalleDatasourceImpl extends IncapacidadDetalleDatasource
{
  final LoggerSingleton log = LoggerSingleton.getInstance('IncapacidadDetalleDatasourceImpl');
  final DioClient httpService = DioClient();
  final String accessToken;

  IncapacidadDetalleDatasourceImpl({required this.accessToken});

  @override
  Future<IncapacidadDetalle> getIncapacidad(int idIncapacidad) async
  {
    httpService.setAccessToken(accessToken);
    
    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/incapacidades/$idIncapacidad';

      final response = await httpService.dio.get(url);
      
      final incapacidad = IncapacidadDetalleMapper.jsonToEntity(response.data);

      return incapacidad;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener la incapacidad (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al obtener la informaciún. Contacte con el administrador de sistemas.';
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
  Future<IncapacidadDetalle> cancelarIncapacidad(String numeroUsuario, Map<String, dynamic> incapacidad) async
  {
    httpService.setAccessToken(accessToken);

    try {
      final String method = 'DELETE';
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/incapacidades/$numeroUsuario';

      final response = await httpService.dio.request(url, data: incapacidad, options: Options(method: method));
      
      final inc = IncapacidadDetalleMapper.jsonToEntity(response.data);

      return inc;
    } on DioException catch (e) {
      log.logger.warning('Error al cancelar la incapacidad (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al cancelar la incapacidad. Contacte con el administrador de sistemas.';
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
  Future<List<TipoIncapacidad>> getTipoIncapacidad() async
  {
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/incapacidades/tipos-incapacidades';
      final List<TipoIncapacidad> tiposIncapacidades = [];

      final response = await httpService.dio.get(url);      

      for (final tipoIncapacidad in response.data ?? []) 
      {
        tiposIncapacidades.add(TipoIncapacidadMapper.jsonToEntity(tipoIncapacidad));
      }

      return tiposIncapacidades;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el tipo de incapacidad (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
  Future<List<ControlIncapacidad>> getControlIncapacidad() async
  {
    httpService.setAccessToken(accessToken);
    
    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/incapacidades/control-incapacidades';
      final List<ControlIncapacidad> controlIncapacidades = [];

      final response = await httpService.dio.get(url);      

      for (final controlIncapacidad in response.data ?? []) 
      {
        controlIncapacidades.add(ControlIncapacidadMapper.jsonToEntity(controlIncapacidad));
      }

      return controlIncapacidades;
    } on DioException catch (e) {
      log.logger.warning('Error al obtener el control de incapacidad (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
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
  Future<List<RiesgoTrabajo>> getRiesgoTrabajo() async
  {
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/incapacidades/riesgos-trabajos';
      final List<RiesgoTrabajo> riesgoTrabajo = [];

      final response = await httpService.dio.get(url);      

      for(final rsgTrabajo in response.data ?? []) 
      {
        riesgoTrabajo.add(RiesgoTrabajoMapper.jsonToEntity(rsgTrabajo));
      }

      return riesgoTrabajo;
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
  
  @override
  Future<List<TipoRiesgo>> getTipoRiesgo() async
  {
    httpService.setAccessToken(accessToken);

    try {
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      String url = '$contexto/incapacidades/tipos-riesgos';
      final List<TipoRiesgo> tipoRiesgo = [];

      final response = await httpService.dio.get(url);      

      for (final tiposRiesgos in response.data ?? []) 
      {
        tipoRiesgo.add(TipoRiesgoMapper.jsonToEntity(tiposRiesgos));
      }

      return tipoRiesgo;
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

  @override
  Future<IncapacidadGuardarDetalle> guardarIncapacidad(Map<String, dynamic> incapacidad) async
  {
    httpService.setAccessToken(accessToken);

    try {
      final String method = 'POST';
      String contexto = Environment.obtenerUrlPorNombre('Movil'); 
      final String url = '$contexto/incapacidades';

      final response = await httpService.dio.request(url, data: incapacidad, options: Options(method: method));

      final inc = IncapacidadGuardarDetalleMapper.jsonToEntity(response.data);

      return inc;
    } on DioException catch (e) {
      log.logger.warning('Error al guardar incapacidad (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = _obtenerMensajeError(e.response?.data);
          log.logger.warning('Error $statusCode: $mensaje');
          throw SGPMovilException(mensaje);
        case DioExceptionType.cancel:
          throw SGPMovilException('La petición fue cancelada');
        case DioExceptionType.connectionError:
          throw NetworkException();
        default:
          final mensaje = _obtenerMensajeError(e.response?.data);
          log.logger.warning('Error $statusCode: $mensaje');
          throw SGPMovilException(mensaje);
      }
    }
  }

  String _obtenerMensajeError(dynamic data) 
  {
    const String mensajePorDefecto = 'No fue posible guardar la incapacidad. Contacte con el administrador de sistemas.';

    String filtrarMensaje(String texto) {
      final limpio = texto.trim();
      if (limpio.toLowerCase().contains('internal server error')) {
        return mensajePorDefecto;
      }
      return limpio;
    }
    
    if (data is String && data.trim().isNotEmpty) {
      return filtrarMensaje(data);
    }

    if (data is Map) 
    {
      for (final key in ['mensajeError', 'message', 'mensaje', 'error', 'detail', 'title']) 
      {
        final value = data[key];
        if (value is String && value.trim().isNotEmpty) {
          return filtrarMensaje(value);
        }
      }

      final errors = data['errors'];
      if (errors is Map) {
        for (final value in errors.values) 
        {
          if (value is String && value.trim().isNotEmpty) {
            return filtrarMensaje(value);
          }
          if (value is Iterable) {
            for (final message in value) {
              if (message is String && message.trim().isNotEmpty) {
                return filtrarMensaje(message);
              }
            }
          }
        }
      }
    }

    return mensajePorDefecto;
  }

}