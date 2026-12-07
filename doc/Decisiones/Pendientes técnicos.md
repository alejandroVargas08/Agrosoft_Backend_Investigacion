---
tags: [pendiente]
---
# Pendientes técnicos

Esto salió al revisar el código:

- [ ] **`synchronize: true`** en `app.module.ts`. TypeORM cambia las tablas solo cada vez que arranca y puede borrar columnas. Para producción conviene apagarlo y usar solo las migraciones.
- [ ] **`POST /api/sensor-lecturas` sin autenticación.** El hardware no tiene sesión. Falta una credencial de dispositivo, por ejemplo una API key por sensor.
- [ ] **`/api/actividadHistorial` sin guardia.** Cualquiera puede leer y crear historial de actividades.
- [ ] **Comercial, Finanzas, Wiki EPAs, `loteProduccion`, `productos-agro`, `historial-precios-lote` y `inventario/reservas`** solo piden sesión, no un permiso específico. Cualquier usuario con sesión, incluido un aprendiz, puede crear o borrar ahí.
- [ ] **`GET /api/notificaciones/:usuarioId` y `GET /api/ia/conversaciones/usuario/:usuarioId`** reciben el id por la URL. Hay que confirmar que un usuario no pueda ver lo de otro.
- [ ] Las carpetas se llaman unas `infrastructure` y otras `infraestructure`, e incluso hay una `infrastruture` en pagos. Conviene unificarlas.

Ver [[Endpoints públicos]]