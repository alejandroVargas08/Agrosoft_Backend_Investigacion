---
tags: [modulo]
endpoints: 1
---
# AgroBot

El asistente del sistema. Un enrutador busca palabras clave en el mensaje (tareas, cultivos, sensores, incidencias, inventario, drones, plagas, finanzas, usuarios), arma el contexto con datos reales de cada fuente respetando el acceso del usuario y se lo pasa a [[IA]]. A los saludos les responde directo, sin llamar al modelo.

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| POST | `/api/agrobot/conversaciones/:id/chat` | sesión |

← [[00 Inicio]]