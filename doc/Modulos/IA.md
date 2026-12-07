---
tags: [modulo]
endpoints: 6
---
# IA

Conversaciones y mensajes con Ollama, en texto o con imágenes. Lo usan [[AgroBot]], [[Drones]] y [[Diseño de terreno]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| POST | `/api/ia/conversaciones` | sesión |
| DELETE | `/api/ia/conversaciones/:id` | sesión |
| POST | `/api/ia/conversaciones/:id/analizar-imagen` | sesión |
| POST | `/api/ia/conversaciones/:id/chat` | sesión |
| GET | `/api/ia/conversaciones/:id/mensajes` | sesión |
| GET | `/api/ia/conversaciones/usuario/:usuarioId` | sesión |

← [[00 Inicio]]