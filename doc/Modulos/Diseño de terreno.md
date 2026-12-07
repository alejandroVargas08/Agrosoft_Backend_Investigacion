---
tags: [modulo]
endpoints: 5
---
# Diseño de terreno

Evalúa el terreno de un lote y propone hasta 3 diseños de siembra. Combina varias fuentes: clima (Open-Meteo), suelo (SoilGrids), elevación, objetos como casas, vías y árboles (OpenStreetMap y Microsoft), imagen satelital (Esri con respaldo de Google Static Maps) y detección con IA en las fotos del dron o en la imagen satelital.

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/diseno-terreno/cultivos` | terreno.ver |
| GET | `/api/diseno-terreno/evaluaciones` | terreno.ver |
| POST | `/api/diseno-terreno/evaluaciones` | terreno.evaluar |
| GET | `/api/diseno-terreno/evaluaciones/:id` | terreno.ver |
| GET | `/api/diseno-terreno/evaluaciones/:id/diseno/:cultivo` | terreno.ver |

← [[00 Inicio]]