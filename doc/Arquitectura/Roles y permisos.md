---
tags: [arquitectura, seguridad]
---
# Roles y permisos

Los crea `SemillaIamService` al arrancar. Un usuario tiene los permisos de su rol más los que se le asignen a mano.

| Permiso | Administrador | Instructor | Aprendiz |
|---|:-:|:-:|:-:|
| usuarios.gestionar | ✓ | | |
| fichas.ver_todas | ✓ | | |
| lotes.ver | ✓ | ✓ | ✓ |
| lotes.gestionar | ✓ | | |
| cultivos.ver | ✓ | ✓ | ✓ |
| cultivos.gestionar | ✓ | ✓ | |
| actividades.ver | ✓ | ✓ | ✓ |
| actividades.gestionar | ✓ | ✓ | |
| actividades.asignar | ✓ | ✓ | |
| actividades.revisar | ✓ | ✓ | |
| actividades.ejecutar | ✓ | | ✓ |
| incidencias.ver | ✓ | ✓ | ✓ |
| incidencias.gestionar | ✓ | ✓ | ✓ |
| drones.ver | ✓ | ✓ | ✓ |
| drones.gestionar | ✓ | | |
| vuelos.ver | ✓ | ✓ | ✓ |
| vuelos.gestionar | ✓ | | |
| vuelos.cargar_imagenes | ✓ | | |
| analisis.solicitar | ✓ | ✓ | |
| sensores.ver | ✓ | ✓ | ✓ |
| sensores.gestionar | ✓ | ✓ | |
| inventario.ver | ✓ | ✓ | ✓ |
| inventario.gestionar | ✓ | ✓ | |
| terreno.ver | ✓ | ✓ | ✓ |
| terreno.evaluar | ✓ | ✓ | |

En el código, `@Autenticado(permiso)` y `@RequierePermisos(permiso)` aplican `JwtAuthGuard` y `PermisosGuard`. `@AccesoActividad()` además revisa que la actividad sea visible para el usuario.

← [[00 Inicio]]