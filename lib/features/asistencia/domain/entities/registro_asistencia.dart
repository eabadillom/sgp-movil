class RegistroAsistencia 
{
  final int id;
  final DateTime fecha;
  final DateTime? horaEntrada;
  final DateTime? horaSalida;
  final String codigoRegistro;

  RegistroAsistencia({
    required this.id,
    required this.fecha,
    required this.horaEntrada,
    required this.horaSalida,
    required this.codigoRegistro,
  });

  @override
  bool operator ==(Object other) => identical(this, other) || other is RegistroAsistencia && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
  
}