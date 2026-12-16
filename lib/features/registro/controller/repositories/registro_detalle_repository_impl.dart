import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/registro/domain/domain.dart';

class RegistroDetalleRepositoryImpl extends RegistroDetalleRepository
{
  final RegistroDetalleDatasource datasource;

  RegistroDetalleRepositoryImpl(this.datasource);
  
  @override
  Future<Results<RegistroDetalle>> registroDetalle(int idRegistro) async
  {
    try {
      final resultado = await datasource.registroDetalle(idRegistro);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
  @override
  Future<Results<RegistroDetalle>> actualizarRegistro(int id, Map<String, dynamic> registro) async
  {
    try {
      final resultado = await datasource.actualizarRegistro(id, registro);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}
