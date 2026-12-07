---
tags: [decision]
estado: decidida
---
# Acceso por fichas

**Decisión:** los datos se separan por ficha (programa de formación) y se combinan con roles y permisos.

- Los lotes comunes de la unidad productiva los ven todos. En la base, la ficha va en `NULL`.
- Los instructores ven solo las fichas que tienen a cargo (`usuario_programas_formacion`).
- Quien tiene `fichas.ver_todas` ve todas las fichas.
- El [[AgroBot]] y los [[Avisos]] respetan la misma regla.

Ver [[Roles y permisos]] · [[IAM]] · [[Territorio]]