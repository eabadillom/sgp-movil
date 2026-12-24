# Changelog

Todos los cambios importantes en este proyecto serán documentados en este archivo.

Este proyecto sigue versionado semántico (SemVer) y el formato de [Keep a Changelog](https://keepachangelog.com/es-ES/1.0.0/).

---
## [1.2.0] - 2026-12-24
### Changed
* Se actualiza el DTO y Mapper para incorporar la información adicional del endpoint de asistencia del empleado recibida desde el API. Ademas se ajustan las pantallas para mostrar los nuevos datos.

## [1.2.0] - 2026-12-18
### Changed
* Se modifican las nomenclaturas de las peticiones que se hacen a sgp-api
* Se agrega una mejor gestion de errores en el dispositivo
* Se mejora la validacion del login
* Se modifican algunas pantallas para la correcta visualización de los errores
* Se separa la petición del endpoint de empleados de las consultas de incapacidades
* Se agrega nota para el compilado y ejecucion de la aplicación
* Se agrega icono de carga al buscar las asistencias del empleado
* Se ordena alfabeticamente la lista de empleados en asistencia

## [1.1.2] - 2026-11-25
### Added
* Se agrega pantalla para la consulta de empleados con registro de asistencia durante un periodo.
* Se agrega pantalla para ver el detalle de 1 empleado durante un periodo de asistencia

## [1.1.1] - 2026-11-12

### Changed
* Se corrige como se modifica y muestran las notificaciones.
* Se corrige la consulta de las incapacidades.
* Se corrige el actualizar de las listas de permisos/vacaciones/articulos/uniformes al aprobar o cancelar un elemento.

## [1.1.0] - 2026-11-11

### Added
* Agregar un módulo completo para el cambio de contraseña del usuario, incluyendo:
 * Modelos.
 * Conversores de objetos (mappers).
 * Pantallas.

### Changed
* Actualizar la función login de LoginDatasourceImpl para utilizar el nuevo mecanismo de acceso a la API para la solicitud del token.
* Se rediseñan pantallas para una mejor presentación de la aplicación

## [1.0.0] - 2025-09-28
### Added
- Login
- Dashboard (Pagina principal)
- SideMenu (Menu lateral)
- Incapacidades
 - Agregar nueva incapacidad
 - Detalle de la incapacidad (Cancelar una incapacidad) 
- Vacaciones
 - Detalle de las vacaciones (Aprobar o Cancelar una solicitud de vacaciones)
- Permisos
 - Detalle de los permisos (Aprobar o Cancelar una solicitud de permiso)
- Ausencias
 - Detalle de las ausencias (Justificar ausencia)
- Retardos
 - Detalle de los retardos (Justificar retardos)
- Uniformes
 - Detalle de los uniformes (Autorizar o Rechazar un uniforme)
- Articulos
 - Detalle de los articulos (Autorizar o Rechazar un articulo)

## Nota
Los cambios previos a esta versión (desde el inicio del proyecto) no están documentados por tratarse de la fase inicial de desarrollo.
