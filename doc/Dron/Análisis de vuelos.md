---
tags: [hardware, dron]
---
# Análisis de vuelos

Dron: **DJI Mavic 3 Multispectral (Mavic 3M)**

## Flujo

```mermaid
flowchart TD
  A[Crear vuelo] --> B[Subir fotos del vuelo]
  B --> C[Extraer metadatos DJI<br/>GPS, altura, bandas]
  C --> D[Solicitar análisis]
  D --> E[Procesar cada captura<br/>GeoTIFF multiespectral]
  E --> F[Calcular índices<br/>NDVI · GNDVI · NDRE · NDWI]
  F --> G[Ollama interpreta<br/>hasta DRONES_IA_MAX_CAPTURAS]
  G --> H[Resumen del vuelo<br/>y capas de color]
```

- El análisis corre en segundo plano y guarda el progreso cada 10 capturas.
- Si el servidor se reinicia, `RecuperarAnalisisInterrumpidosService` retoma los análisis.
- Las capturas con 0 píxeles válidos se omiten.
- Las fotos también le sirven al [[Diseño de terreno]] para detectar construcciones, vías, agua y árboles.

Ver [[Drones]] · [[IA]]