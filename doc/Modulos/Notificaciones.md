---
tags: [modulo]
endpoints: 6
---
# Notificaciones

Las notificaciones de la campana de la app y el registro de dispositivos para push con Firebase.

Ver [[Avisos]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| POST | `/api/notificaciones` | sesión |
| DELETE | `/api/notificaciones/:id` | sesión |
| PATCH | `/api/notificaciones/:id/leida` | sesión |
| GET | `/api/notificaciones/:usuarioId` | sesión |
| POST | `/api/push/dispositivos` | sesión |
| POST | `/api/push/dispositivos/baja` | sesión |

← [[00 Inicio]]