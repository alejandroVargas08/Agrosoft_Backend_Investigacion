---
tags: [arquitectura, bd]
---
# Base de datos

PostgreSQL con TypeORM. Las migraciones están en `src/migrations` (`InitSchema` y `GenerateFullTables`).

| Módulo | Tablas |
|---|---|
| [[IAM]] | usuarios, roles, permisos, rol_permisos, permisos_de_usuarios, programas_formacion, usuario_programas_formacion, programa_codigos_invitacion, email_codes |
| [[Territorio]] | lotes, sublotes |
| [[Producción]] | cultivos, cultivo_historial, actividad_asignaciones, actividad_historial, actividades_evidencias, actividades_herramientas, actividad_insumos, actividades_insumos_reserva, actividades_insumos_uso, actividades_responsables, actividades_servicios, usos_herramientas, incidencias, tratamientos, lotes_produccion, movimientos_produccion, historial_precios_lote, productos_agro, novedades |
| [[Inventario]] | insumos, categorias, almacenes, proveedores, movimientos_insumos, reservas |
| [[IoT]] | tipos_sensores, sensores, sensor_lecturas, sensor_alertas, iot_global_config |
| [[Drones]] | drones, drone_vuelos, drone_capturas, drone_analisis, drone_resultados_captura |
| [[Diseño de terreno]] | terreno_evaluaciones, terreno_cultivos_aptitud |
| [[IA]] | conversaciones_ia, mensajes_ia |
| [[Wiki EPAs]] | epas, wiki_tipo_epa, tipos_cultivos_wiki |
| [[Notificaciones]] / [[Avisos]] | notificaciones, dispositivos_push, preferencias_notificacion, avisos_registro |
| [[Telegram]] | telegram_usuarios, telegram_codigos_vinculacion, telegram_form_estado |
| [[Comercial]] | clientes, ventas, ventas_detalles, facturas, pagos |
| [[Finanzas]] | finanzas, transaccion_financiera |

Ver [[Pendientes técnicos]] sobre `synchronize: true`.

← [[00 Inicio]]