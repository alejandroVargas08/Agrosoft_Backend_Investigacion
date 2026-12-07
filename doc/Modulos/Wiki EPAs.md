---
tags: [modulo]
endpoints: 16
---
# Wiki EPAs

La wiki de enfermedades, plagas y arvenses (EPAs), sus tipos y los tipos de cultivo susceptibles. Puede importar datos de la API externa AgroVision (`AGROVISION_URL`, `AGROVISION_IMPORTAR`).

Ver [[Wiki EPA con API externa]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/epas` | sesión |
| POST | `/api/epas` | sesión |
| DELETE | `/api/epas/:id` | sesión |
| GET | `/api/epas/:id` | sesión |
| PATCH | `/api/epas/:id` | sesión |
| POST | `/api/epas/importar-agrovision` | usuarios.gestionar |
| GET | `/api/tipos-cultivos-wiki` | sesión |
| POST | `/api/tipos-cultivos-wiki` | sesión |
| DELETE | `/api/tipos-cultivos-wiki/:id` | sesión |
| GET | `/api/tipos-cultivos-wiki/:id` | sesión |
| PATCH | `/api/tipos-cultivos-wiki/:id` | sesión |
| GET | `/api/wiki-tipo-epa` | sesión |
| POST | `/api/wiki-tipo-epa` | sesión |
| DELETE | `/api/wiki-tipo-epa/:id` | sesión |
| GET | `/api/wiki-tipo-epa/:id` | sesión |
| PATCH | `/api/wiki-tipo-epa/:id` | sesión |

← [[00 Inicio]]