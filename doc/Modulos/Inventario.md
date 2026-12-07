---
tags: [modulo]
endpoints: 14
---
# Inventario

Insumos, categorías, almacenes, proveedores, movimientos y reservas. Avisa cuando un insumo baja del stock mínimo.

Ver [[Avisos]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| GET | `/api/inventario/almacenes` | inventario.ver |
| POST | `/api/inventario/almacenes` | inventario.gestionar |
| GET | `/api/inventario/categorias` | inventario.ver |
| POST | `/api/inventario/categorias` | inventario.gestionar |
| GET | `/api/inventario/insumos` | inventario.ver |
| POST | `/api/inventario/insumos` | inventario.gestionar |
| GET | `/api/inventario/insumos/bajo-stock-minimo` | inventario.ver |
| GET | `/api/inventario/movimientos` | inventario.ver |
| POST | `/api/inventario/movimientos` | inventario.gestionar |
| GET | `/api/inventario/proveedores` | inventario.ver |
| POST | `/api/inventario/proveedores` | inventario.gestionar |
| POST | `/api/inventario/reservas` | sesión |
| PATCH | `/api/inventario/reservas/:id/cancelar` | sesión |
| PATCH | `/api/inventario/reservas/:id/confirmar` | sesión |

← [[00 Inicio]]