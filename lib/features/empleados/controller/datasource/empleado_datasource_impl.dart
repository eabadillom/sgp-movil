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
    } catch (e) {
      log.logger.warning(e.toString());
      throw Exception("Hubo algun problema al obtener la informacion");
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
    } catch (e) {
      log.logger.warning(e.toString());
      throw Exception("Hubo algun problema al obtener la informacion");
    }
  }

}
