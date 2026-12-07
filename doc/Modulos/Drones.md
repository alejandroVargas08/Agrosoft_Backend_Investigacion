---
tags: [modulo]
endpoints: 17
---
# Drones

Drones, vuelos, carga de imágenes del DJI Mavic 3M y análisis multiespectral (NDVI, GNDVI, NDRE, NDWI) con interpretación de Ollama.

Ver [[Análisis de vuelos]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/analisis-vuelo/:id` | vuelos.ver |
| GET | `/api/analisis-vuelo/:id/resultados` | vuelos.ver |
| GET | `/api/drones` | drones.ver |
| POST | `/api/drones` | drones.gestionar |
| DELETE | `/api/drones/:id` | drones.gestionar |
| GET | `/api/drones/:id` | drones.ver |
| PATCH | `/api/drones/:id` | drones.gestionar |
| GET | `/api/vuelos` | vuelos.ver |
| POST | `/api/vuelos` | vuelos.gestionar |
| DELETE | `/api/vuelos/:id` | vuelos.gestionar |
| GET | `/api/vuelos/:id` | vuelos.ver |
| GET | `/api/vuelos/:id/analisis` | vuelos.ver |
| POST | `/api/vuelos/:id/analisis` | analisis.solicitar |
| POST | `/api/vuelos/:id/archivos` | vuelos.cargar_imagenes |
| GET | `/api/vuelos/:id/capturas` | vuelos.ver |
| GET | `/api/vuelos/:id/capturas/:capturaId/capa` | vuelos.ver |
| GET | `/api/vuelos/:id/capturas/:capturaId/imagen` | vuelos.ver |

← [[00 Inicio]]