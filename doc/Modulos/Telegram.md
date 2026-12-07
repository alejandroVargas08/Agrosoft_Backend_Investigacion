---
tags: [modulo]
endpoints: 3
---
# Telegram

El bot de AgroSoft. Se vincula la cuenta con `/start CODIGO`, donde el código sale de la pantalla de Configuración. Incluye los flujos de registrar incidencia y tratamiento, y envía los avisos por Telegram. Se apaga con `TELEGRAM_ENABLED=false`.

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| DELETE | `/api/telegram/vinculacion` | sesión |
| GET | `/api/telegram/vinculacion` | sesión |
| POST | `/api/telegram/vinculacion/codigo` | sesión |

← [[00 Inicio]]