import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/login/domain/domain.dart';
import '../controller.dart';

class LoginRepositoryImpl 
{
  final LoginDatasourceImpl dataSource;

  LoginRepositoryImpl({LoginDatasourceImpl? dataSource}) : dataSource = dataSource ?? LoginDatasourceImpl();

  Future<Results<int>> checkTokenStatus(String token) async
  {
    try {
      final resultado = await dataSource.checkTokenStatus(token);

      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  Future<Results<LoginUsuario>> login(String numeroEmpleado, String nombre, String password) async
  {
    try {
      final resultado = await dataSource.login(numeroEmpleado, nombre, password);
    
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  Future<Results<String>> deshabilitar(String token) async
  {
    try {
      final resultado = await dataSource.deshabilitar(token);
      
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}