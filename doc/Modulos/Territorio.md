---
tags: [modulo]
endpoints: 12
---
# Territorio

Lotes y sublotes con su geometría (polígonos y puntos). Un lote puede ser común a la unidad productiva o estar asignado a una ficha.

Ver [[Acceso por fichas]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/territorio/lotes` | lotes.ver |
| POST | `/api/territorio/lotes` | lotes.gestionar |
| DELETE | `/api/territorio/lotes/:id` | lotes.gestionar |
| GET | `/api/territorio/lotes/:id` | lotes.ver |
| PATCH | `/api/territorio/lotes/:id` | lotes.gestionar |
| PATCH | `/api/territorio/lotes/:id/estado` | lotes.gestionar |
| PATCH | `/api/territorio/lotes/:id/programa` | lotes.gestionar |
| POST | `/api/territorio/sublotes` | lotes.gestionar |
| DELETE | `/api/territorio/sublotes/:id` | lotes.gestionar |
| PATCH | `/api/territorio/sublotes/:id` | lotes.gestionar |
| PATCH | `/api/territorio/sublotes/:id/estado` | lotes.gestionar |
| GET | `/api/territorio/sublotes/por-lote/:loteId` | lotes.ver |

← [[00 Inicio]]