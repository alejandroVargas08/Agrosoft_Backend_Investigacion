---
tags: [api]
---
# Endpoints públicos

Estos endpoints no piden token:

| Método | Ruta |
|---|---|
| POST | `/api/email-codes/enviar` |
| POST | `/api/email-codes/verificar` |
| POST | `/api/email-codes/restablecer` |
| GET | `/api/programas-formacion` |
| POST | `/api/usuarios` |
| POST | `/api/usuarios/login/dos-pasos` |
| POST | `/api/usuarios/login` |
| POST | `/api/usuarios/login-rostro` |
| POST | `/api/sensor-lecturas` |
| POST | `/api/actividadHistorial` |
| GET | `/api/actividadHistorial/actividad/:actividadId` |

`POST /api/sensor-lecturas` queda abierto a propósito porque el hardware no tiene sesión (ver [[Pendientes técnicos]]).

`/api/actividadHistorial` también quedó sin guardia; hay que revisarlo.

← [[00 Inicio]]