import 'dart:async';

import 'package:dio/dio.dart';
import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/login/contoller/controller.dart';
import 'package:sgp_movil/features/login/domain/domain.dart';

class LoginDatasourceImpl 
{
  final LoggerSingleton log = LoggerSingleton.getInstance('LoginDatasourceImpl');
  final DioClient httpService = DioClient();

  Future<int> checkTokenStatus(String token) async 
  {
    log.setupLoggin();
    final int status;
    try {
      httpService.setAccessToken(token);
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/sesiones/verificar';
      final response = await httpService.dio.get(url);

      if (response.statusCode == 200) {
        log.logger.info('Token con salud');
        status = 200;
      } else {
        log.logger.info('Token expirado');
        status = -1;
      }

      //Token tokenOb = TokenMapper.tokenJsonToEntity(response.data);
      //log.logger.info('Token: $tokenOb');
      return status;
    } on DioException catch (e) {
      log.logger.warning('Error al validar el token (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al validar la sesión. Contacte con el administrador de sistemas.';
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

  Future<LoginUsuario> login(String numeroEmpleado, String nombre, String contrasenia) async 
  {
    log.setupLoggin();
    try {
      httpService.setBasicAuth(nombre, contrasenia);
      //final response = await httpService.dio.get('/generar', data: {'numeroUsuario': numeroEmpleado});
      //final response = await httpService.dio.get('/generar', queryParameters: {'numeroEmpleado': numeroEmpleado});
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/sesiones';
      final response = await httpService.dio.request(url, data: {'numeroUsuario': numeroEmpleado}, options: Options(method: 'POST'));

      LoginUsuario loginUsuario = LoginUsuarioMapper.tokenJsonToEntity(response.data);

      return loginUsuario;
    } on DioException catch (e) {
      log.logger.warning('Error al iniciar sesión (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al iniciar sesión. Contacte con el administrador de sistemas.';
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

  Future<String> deshabilitar(String token) async 
  {
    log.setupLoggin();
    try 
    {
      httpService.setAccessToken(token);
      String contexto = Environment.obtenerUrlPorNombre('Movil');
      String url = '$contexto/sesiones/logout';
      String method = 'GET';

      final response = await httpService.dio.request(url, options: Options(method: method));

      if (response.statusCode == 200) {
        log.logger.info('Respuesta ${response.data}');
        return 'Has cerrado sesión correctamente';
      } else {
        log.logger.warning('Logout fallido: ${response.data}');
        return 'Fallo al cerrar sesión';
      }
    } on DioException catch (e) {
      log.logger.warning('Error al salir de sesión (${e.response?.statusCode}): ${e.response?.data ?? e.message}');
      final statusCode = e.response?.statusCode;

      switch (e.type) 
      {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ConnectionTimeoutException();
        case DioExceptionType.badResponse:
          final mensaje = e.response?.data?['message'] ?? 'Hubo algún problema al salir de sesión. Contacte con el administrador de sistemas.';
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
