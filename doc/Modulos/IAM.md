---
tags: [modulo]
endpoints: 52
---
# IAM

Usuarios, roles, permisos y fichas (programas de formación). Hay login con contraseña, verificación en dos pasos por correo y login con reconocimiento facial (face-api). Emite el JWT y aplica el acceso por ficha.

Ver [[Roles y permisos]] y [[Acceso por fichas]].

## Endpoints

| Método | Ruta | Acceso |
|---|---|---|
| POST | `/api/email-codes/enviar` | pública |
| POST | `/api/email-codes/restablecer` | pública |
| POST | `/api/email-codes/verificar` | pública |
| GET | `/api/mi-acceso` | sesión |
| GET | `/api/mi-acceso/programas` | sesión |
| GET | `/api/mis-fichas/:id/codigo-invitacion` | sesión |
| POST | `/api/mis-fichas/:id/codigo-invitacion` | sesión |
| GET | `/api/permisos` | usuarios.gestionar |
| POST | `/api/permisos` | usuarios.gestionar |
| DELETE | `/api/permisos/:id` | usuarios.gestionar |
| PUT | `/api/permisos/:id` | usuarios.gestionar |
| GET | `/api/programas-formacion` | pública |
| POST | `/api/programas-formacion` | usuarios.gestionar |
| PATCH | `/api/programas-formacion/:id` | usuarios.gestionar |
| GET | `/api/programas-formacion/resumen` | usuarios.gestionar |
| GET | `/api/programas-formacion/todos` | usuarios.gestionar |
| POST | `/api/rol-permisos` | usuarios.gestionar |
| GET | `/api/rol-permisos/:rolId` | usuarios.gestionar |
| DELETE | `/api/rol-permisos/:rolId/:permisoId` | usuarios.gestionar |
| GET | `/api/roles` | usuarios.gestionar |
| POST | `/api/roles` | usuarios.gestionar |
| DELETE | `/api/roles/:id` | usuarios.gestionar |
| PUT | `/api/roles/:id` | usuarios.gestionar |
| POST | `/api/usuario-permisos` | usuarios.gestionar |
| GET | `/api/usuario-permisos/:usuarioId` | usuarios.gestionar |
| DELETE | `/api/usuario-permisos/:usuarioId/:permisoId` | usuarios.gestionar |
| GET | `/api/usuarios` | usuarios.gestionar |
| POST | `/api/usuarios` | pública |
| DELETE | `/api/usuarios/:id` | usuarios.gestionar |
| GET | `/api/usuarios/:id` | sesión |
| PATCH | `/api/usuarios/:id` | sesión |
| PATCH | `/api/usuarios/:id/aprobar` | usuarios.gestionar |
| PATCH | `/api/usuarios/:id/contrasena` | usuarios.gestionar |
| PATCH | `/api/usuarios/:id/programa` | usuarios.gestionar |
| PATCH | `/api/usuarios/:id/rechazar` | usuarios.gestionar |
| PATCH | `/api/usuarios/:id/rol` | usuarios.gestionar |
| GET | `/api/usuarios/:usuarioId/programas` | usuarios.gestionar |
| POST | `/api/usuarios/:usuarioId/programas` | usuarios.gestionar |
| DELETE | `/api/usuarios/:usuarioId/programas/:programaFormacionId` | usuarios.gestionar |
| POST | `/api/usuarios/admin` | usuarios.gestionar |
| GET | `/api/usuarios/aprendices` | actividades.asignar |
| POST | `/api/usuarios/login` | pública |
| POST | `/api/usuarios/login-rostro` | pública |
| POST | `/api/usuarios/login/dos-pasos` | pública |
| GET | `/api/usuarios/mi-perfil` | sesión |
| PATCH | `/api/usuarios/mi-perfil` | sesión |
| DELETE | `/api/usuarios/mi-rostro` | sesión |
| GET | `/api/usuarios/mi-rostro` | sesión |
| POST | `/api/usuarios/mi-rostro` | sesión |
| GET | `/api/usuarios/rostros/estado` | usuarios.gestionar |
| POST | `/api/usuarios/rostros/referencias` | usuarios.gestionar |
| GET | `/api/usuarios/solicitudes` | usuarios.gestionar |

← [[00 Inicio]]