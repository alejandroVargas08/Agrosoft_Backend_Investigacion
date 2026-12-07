---
tags: [modulo]
endpoints: 2
---
# Avisos

El `VigilanteAvisosService` revisa cada minuto si pasó algo que haya que avisar. Lo hace por consulta para cubrir todos los caminos (la app, el bot o un script) sin tocar los demás módulos. La primera vez solo toma nota de lo que ya existía, para no mandar avisos viejos de golpe. Se apaga con `AVISOS_ENABLED`.

Hay cuatro tipos de aviso, y cada usuario los activa o apaga en Configuración (por defecto todos están encendidos):
- `alerta_sensor`
- `stock_bajo`
- `actividad_vencida`
- `incidencia`

Solo les llega a los usuarios activos que tienen el permiso del tema y que ven la ficha (ver [[Acceso por fichas]]).

Los canales son la campana ([[Notificaciones]]), push con Firebase y [[Telegram]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/notificaciones-preferencias` | sesión |
| PUT | `/api/notificaciones-preferencias` | sesión |

← [[00 Inicio]]