---
tags: [modulo]
endpoints: 90
---
# Producción

Cultivos, actividades, asignaciones a aprendices (iniciar, entregar, aprobar o devolver), evidencias con fotos, insumos, herramientas, servicios, responsables, incidencias, tratamientos, lotes de producción, productos agro y novedades.

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/actividad/:actividadId/herramientas` | sesión + actividad visible |
| POST | `/api/actividad/:actividadId/herramientas` | sesión + actividad visible |
| DELETE | `/api/actividad/:actividadId/herramientas/:id` | sesión + actividad visible |
| PATCH | `/api/actividad/:actividadId/herramientas/:id/reestimar` | sesión + actividad visible |
| GET | `/api/actividad/:actividadId/insumoReserva` | sesión + actividad visible |
| POST | `/api/actividad/:actividadId/insumoReserva` | sesión + actividad visible |
| DELETE | `/api/actividad/:actividadId/insumoReserva/:id` | sesión + actividad visible |
| PATCH | `/api/actividad/:actividadId/insumoReserva/:id` | sesión + actividad visible |
| GET | `/api/actividad/:actividadId/insumoUso` | sesión + actividad visible |
| POST | `/api/actividad/:actividadId/insumoUso` | sesión + actividad visible |
| GET | `/api/actividad/:actividadId/usoHerramienta` | sesión + actividad visible |
| POST | `/api/actividad/:actividadId/usoHerramienta` | sesión + actividad visible |
| GET | `/api/actividadHistorial` | actividades.ver |
| POST | `/api/actividadHistorial` | pública |
| GET | `/api/actividadHistorial/actividad/:actividadId` | pública |
| GET | `/api/actividades` | actividades.ver |
| POST | `/api/actividades` | actividades.gestionar |
| GET | `/api/actividades/:actividadId/asignaciones` | actividades.ver |
| POST | `/api/actividades/:actividadId/asignaciones` | actividades.asignar |
| DELETE | `/api/actividades/:actividadId/asignaciones/:id` | actividades.asignar |
| GET | `/api/actividades/:actividadId/evidencias` | sesión + actividad visible |
| POST | `/api/actividades/:actividadId/evidencias` | sesión + actividad visible |
| DELETE | `/api/actividades/:actividadId/evidencias/:id` | sesión + actividad visible |
| PATCH | `/api/actividades/:actividadId/evidencias/:id/imagenes` | sesión + actividad visible |
| POST | `/api/actividades/:actividadId/evidencias/fotos` | sesión + actividad visible |
| GET | `/api/actividades/:actividadId/insumos` | sesión + actividad visible |
| POST | `/api/actividades/:actividadId/insumos` | sesión + actividad visible |
| DELETE | `/api/actividades/:actividadId/insumos/:id` | sesión + actividad visible |
| GET | `/api/actividades/:actividadId/responsables` | sesión + actividad visible |
| POST | `/api/actividades/:actividadId/responsables` | sesión + actividad visible |
| DELETE | `/api/actividades/:actividadId/responsables/:id` | sesión + actividad visible |
| PATCH | `/api/actividades/:actividadId/responsables/:id` | sesión + actividad visible |
| GET | `/api/actividades/:actividadId/servicios` | sesión + actividad visible |
| POST | `/api/actividades/:actividadId/servicios` | sesión + actividad visible |
| DELETE | `/api/actividades/:actividadId/servicios/:id` | sesión + actividad visible |
| PATCH | `/api/actividades/:actividadId/servicios/:id` | sesión + actividad visible |
| DELETE | `/api/actividades/:id` | actividades.gestionar |
| GET | `/api/actividades/:id` | actividades.ver |
| PATCH | `/api/actividades/:id` | actividades.gestionar |
| PATCH | `/api/actividades/:id/estado` | actividades.gestionar |
| GET | `/api/actividades/cultivo/:cultivoId` | actividades.ver |
| GET | `/api/aprendices/:id/tareas` | actividades.asignar |
| GET | `/api/aprendices/resumen` | actividades.asignar |
| PATCH | `/api/asignaciones/:id/aprobar` | actividades.revisar |
| PATCH | `/api/asignaciones/:id/devolver` | actividades.revisar |
| GET | `/api/asignaciones/por-revisar` | actividades.revisar |
| GET | `/api/cultivos` | cultivos.ver |
| POST | `/api/cultivos` | cultivos.gestionar |
| DELETE | `/api/cultivos/:id` | cultivos.gestionar |
| GET | `/api/cultivos/:id` | cultivos.ver |
| PATCH | `/api/cultivos/:id` | cultivos.gestionar |
| PATCH | `/api/cultivos/:id/finalizar` | cultivos.gestionar |
| GET | `/api/cultivos/:id/historial` | cultivos.ver |
| GET | `/api/historial-precios-lote` | sesión |
| POST | `/api/historial-precios-lote` | sesión |
| DELETE | `/api/historial-precios-lote/:id` | sesión |
| GET | `/api/historial-precios-lote/:id` | sesión |
| PATCH | `/api/historial-precios-lote/:id` | sesión |
| GET | `/api/historial-precios-lote/lote/:loteId` | sesión |
| GET | `/api/incidencias` | incidencias.ver |
| POST | `/api/incidencias` | incidencias.gestionar |
| DELETE | `/api/incidencias/:id` | incidencias.gestionar |
| PATCH | `/api/incidencias/:id/estado` | incidencias.gestionar |
| GET | `/api/instructor/panel/actividades-de-ficha/:programaFormacionId` | actividades.asignar |
| GET | `/api/instructor/panel/aprobadas-por-semana` | actividades.asignar |
| GET | `/api/instructor/panel/proximas-fechas` | actividades.asignar |
| GET | `/api/loteProduccion` | sesión |
| POST | `/api/loteProduccion` | sesión |
| PATCH | `/api/loteProduccion/:id` | sesión |
| PATCH | `/api/loteProduccion/:id/stock` | sesión |
| GET | `/api/loteProduccion/:loteProduccionId/movimientos` | sesión |
| POST | `/api/loteProduccion/:loteProduccionId/movimientos` | sesión |
| GET | `/api/mis-novedades` | actividades.ejecutar |
| POST | `/api/mis-novedades` | actividades.ejecutar |
| GET | `/api/mis-tareas` | actividades.ejecutar |
| GET | `/api/mis-tareas/:id` | actividades.ejecutar |
| PATCH | `/api/mis-tareas/:id/entregar` | actividades.ejecutar |
| PATCH | `/api/mis-tareas/:id/iniciar` | actividades.ejecutar |
| GET | `/api/novedades` | actividades.asignar |
| PATCH | `/api/novedades/:id/atender` | actividades.asignar |
| PATCH | `/api/novedades/:id/descartar` | actividades.asignar |
| GET | `/api/productos-agro` | sesión |
| POST | `/api/productos-agro` | sesión |
| DELETE | `/api/productos-agro/:id` | sesión |
| GET | `/api/productos-agro/:id` | sesión |
| PATCH | `/api/productos-agro/:id` | sesión |
| GET | `/api/tratamientos` | incidencias.ver |
| POST | `/api/tratamientos` | incidencias.gestionar |
| DELETE | `/api/tratamientos/:id` | incidencias.gestionar |
| PATCH | `/api/tratamientos/:id/estado` | incidencias.gestionar |

← [[00 Inicio]]