import 'package:sgp_movil/features/asistencia/asistencia.dart';

class RegistroAsistenciaMapper 
{
  static RegistroAsistencia fromJson(Map<String, dynamic> json) 
  {
    return RegistroAsistencia(
      id: json['id'] as int,
      fecha: _parseFechaHora(json['fecha']),
      horaEntrada: _parseHora(json['horaEntrada']),
      horaSalida: _parseHora(json['horaSalida']),
      codigoRegistro: json['codigoRegistro'] as String,
    );
  }

  static DateTime _parseFechaHora(Object? value) 
  {
    if (value is DateTime) return value;
    if (value is! String) {
      throw FormatException('Formato de fecha inválido: $value');
    }

    final fecha = value.trim();
    if (fecha.isEmpty) {
      throw const FormatException('La fecha no puede estar vacía');
    }

    final coincidencia = RegExp(r'^(\d{4})-(\d{2})-(\d{2})(?:[T ](\d{2}):(\d{2})(?::(\d{2})(?:\.(\d+))?)?)?(?:Z|[+-]\d{2}:?\d{2})?$').firstMatch(fecha);

    if (coincidencia != null) {
      final fraccion = coincidencia.group(7);
      final microsegundos = fraccion == null ? 0 : int.parse(fraccion.padRight(6, '0').substring(0, 6));

      return DateTime(int.parse(coincidencia.group(1)!), int.parse(coincidencia.group(2)!), int.parse(coincidencia.group(3)!), int.parse(coincidencia.group(4) ?? '0'), int.parse(coincidencia.group(5) ?? '0'), int.parse(coincidencia.group(6) ?? '0'), 0, microsegundos);
    }

    return DateTime.parse(fecha);
  }

  static DateTime? _parseHora(Object? value) 
  {
    if (value == null) return null;
    if (value is DateTime) {
      return DateTime(1970, 1, 1, value.hour, value.minute, value.second, value.millisecond, value.microsecond);
    }
    if (value is! String) {
      throw FormatException('Formato de hora inválido: $value');
    }

    final hora = value.trim();
    if (hora.isEmpty) return null;

    final esMarcaSinHora = RegExp(r'^\d{4}-\d{2}-\d{2}T00:00:00(?:\.0+)?(?:Z|[+-]\d{2}:\d{2})?$').hasMatch(hora);
    if (esMarcaSinHora) return null;

    final coincidencia = RegExp(r'^(?:\d{4}-\d{2}-\d{2}T)?(\d{2}):(\d{2})(?::(\d{2})(?:\.(\d+))?)?(?:Z|[+-]\d{2}:?\d{2})?$').firstMatch(hora);

    if (coincidencia == null) {
      throw FormatException('Formato de hora inválido: $value');
    }

    final fraccion = coincidencia.group(4);
    final microsegundos = fraccion == null ? 0 : int.parse(fraccion.padRight(6, '0').substring(0, 6));

    return DateTime(1970, 1, 1, int.parse(coincidencia.group(1)!), int.parse(coincidencia.group(2)!), int.parse(coincidencia.group(3) ?? '0'), 0, microsegundos);
  }
  
}
