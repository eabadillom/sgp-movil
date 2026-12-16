import 'package:sgp_movil/conf/config.dart';
import 'package:sgp_movil/features/incapacidades/domain/domain.dart';

class IncapacidadDetalleRepositoryImpl extends IncapacidadDetalleRepository
{
  final IncapacidadDetalleDatasource datasource;

  IncapacidadDetalleRepositoryImpl(this.datasource);

  @override
  Future<Results<IncapacidadDetalle>> getIncapacidad(int idIncapacidad) async 
  {
    try {
      final resultado = await datasource.getIncapacidad(idIncapacidad);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<IncapacidadDetalle>> cancelarIncapacidad(String numeroUsuario, Map<String, dynamic> incapacidad) async
  {
    try {
      final resultado = await datasource.cancelarIncapacidad(numeroUsuario, incapacidad);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
  @override
  Future<Results<List<TipoIncapacidad>>> getTipoIncapacidad() async
  {
    try {
      final resultado = await datasource.getTipoIncapacidad();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
  @override
  Future<Results<List<ControlIncapacidad>>> getControlIncapacidad() async
  {
    try {
      final resultado = await datasource.getControlIncapacidad();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
  @override
  Future<Results<List<RiesgoTrabajo>>> getRiesgoTrabajo() async
  {
    try {
      final resultado = await datasource.getRiesgoTrabajo();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }
  
  @override
  Future<Results<List<TipoRiesgo>>> getTipoRiesgo() async
  {
    try {
      final resultado = await datasource.getTipoRiesgo();
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

  @override
  Future<Results<IncapacidadGuardarDetalle>> guardarIncapacidad(Map<String, dynamic> incapacidad) async
  {
    try {
      final resultado = await datasource.guardarIncapacidad(incapacidad);
      return Success(resultado);
    } on CustomException catch (e) {
      return Error(ErrorMapper.mapException(e));
    } catch (_) {
      return const Error(UnknownError());
    }
  }

}