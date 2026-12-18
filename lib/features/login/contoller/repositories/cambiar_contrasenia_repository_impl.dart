import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/login/domain/domain.dart';

class CambiarContraseniaRepositoryImpl extends CambiarContraseniaRepository 
{
  final CambiarContraseniaDatasource datasource;

  CambiarContraseniaRepositoryImpl(this.datasource);

  @override
  Future<Results<ControlMovil>> cambiarPalabra(String palabra) async 
  {
    try {
      final resultado = await datasource.cambiarPalabra(palabra);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
}
