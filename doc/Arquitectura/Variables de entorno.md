---
tags: [arquitectura, config]
---
# Variables de entorno

## Servidor
| Variable | Uso |
|---|---|
| `PORT` | Puerto (por defecto 3000) |
| `CORS_ORIGIN_1`, `CORS_ORIGIN_2` | Orígenes permitidos |

## Base de datos
`DB_HOST` · `DB_PORT` · `DB_USERNAME` · `DB_PASSWORD` · `DB_NAME`

## Autenticación
| Variable | Uso |
|---|---|
| `JWT_SECRET`, `JWT_EXPIRES_IN` | Token |
| `IAM_SEMILLA` | Crea roles y permisos al arrancar |
| `CODIGO_REGISTRO_INSTRUCTOR` | Código para registrarse como instructor |
| `RUTA_FOTOS_ROSTRO`, `RUTA_MODELOS_FACEAPI`, `DISTANCIA_ROSTRO` | Login con rostro |
| `MAIL_HOST`, `MAIL_PORT`, `MAIL_USER`, `MAIL_PASSWORD`, `MAIL_FROM` | Correos con códigos |

## IA
`OLLAMA_URL` · `OLLAMA_MODEL` · `OLLAMA_VISION_MODEL` · `OLLAMA_KEEP_ALIVE` (por defecto `1h`)

## Drones
`DRONES_STORAGE_DIR` · `DRONES_IA_MAX_CAPTURAS` (por defecto 8) · `DRON_FOV_DIAGONAL` · `DRON_IA_TIPOS` · `DRON_IA_MAXIMO_FOTOS` · `DRON_IA_LADO_IMAGEN` · `DRON_IA_PARALELO` · `DRON_IA_TIEMPO_MAX_S` · `DRON_IA_CACHE` · `DRON_IA_AGREGA_CASAS`

## Diseño de terreno
`GOOGLE_MAPS_API_KEY` · `TERRENO_ELEVACION` · `OVERPASS_URL` · `OVERPASS_TIEMPO_MAX_S` · `OSM_CACHE` · `MICROSOFT_EDIFICIOS_CACHE` · `MICROSOFT_EDIFICIOS_TIEMPO_MAX_S` · `SATELITE_IA_TIPOS` · `SATELITE_IA_MAXIMO_CELDAS` · `SATELITE_IA_LADO_CELDA_M`

## Integraciones
| Variable | Uso |
|---|---|
| `TELEGRAM_ENABLED`, `TELEGRAM_BOT_TOKEN` | Bot |
| `AVISOS_ENABLED` | Vigilante de avisos |
| `FIREBASE_CREDENTIALS` | Push |
| `AGROVISION_URL`, `AGROVISION_IMPORTAR` | API externa de la Wiki EPA |

← [[00 Inicio]]