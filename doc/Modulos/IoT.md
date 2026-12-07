---
tags: [modulo]
endpoints: 26
---
# IoT

Tipos de sensor, sensores, lecturas, alertas y la configuración global. Cada sensor se conecta por HTTP o por MQTT y tiene un rango operativo. Al recibir una lectura se actualizan su último valor y su estado de conexión.

Ver [[Sensores IoT]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/iot-global-config` | usuarios.gestionar |
| POST | `/api/iot-global-config` | usuarios.gestionar |
| DELETE | `/api/iot-global-config/:id` | usuarios.gestionar |
| GET | `/api/iot-global-config/:id` | usuarios.gestionar |
| PATCH | `/api/iot-global-config/:id` | usuarios.gestionar |
| GET | `/api/sensor-alertas` | sensores.ver |
| POST | `/api/sensor-alertas` | sensores.gestionar |
| DELETE | `/api/sensor-alertas/:id` | sensores.gestionar |
| GET | `/api/sensor-alertas/:id` | sensores.ver |
| PATCH | `/api/sensor-alertas/:id/descartar` | sensores.gestionar |
| GET | `/api/sensor-alertas/sensor/:sensorId` | sensores.ver |
| GET | `/api/sensor-lecturas` | sensores.ver |
| POST | `/api/sensor-lecturas` | pública |
| DELETE | `/api/sensor-lecturas/:id` | sensores.gestionar |
| GET | `/api/sensor-lecturas/:id` | sensores.ver |
| GET | `/api/sensor-lecturas/sensor/:sensorId` | sensores.ver |
| GET | `/api/sensores` | sensores.ver |
| POST | `/api/sensores` | sensores.gestionar |
| DELETE | `/api/sensores/:id` | sensores.gestionar |
| GET | `/api/sensores/:id` | sensores.ver |
| PATCH | `/api/sensores/:id` | sensores.gestionar |
| GET | `/api/tipos-sensores` | sensores.ver |
| POST | `/api/tipos-sensores` | sensores.gestionar |
| DELETE | `/api/tipos-sensores/:id` | sensores.gestionar |
| GET | `/api/tipos-sensores/:id` | sensores.ver |
| PATCH | `/api/tipos-sensores/:id` | sensores.gestionar |

← [[00 Inicio]]