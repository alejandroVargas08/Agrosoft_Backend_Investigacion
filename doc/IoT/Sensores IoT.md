---
tags: [hardware, iot]
---
# Sensores IoT

## Hardware
| Sensor | Mide | Unidad |
|---|---|---|
| DHT22 | Temperatura y humedad relativa | °C y % |
| UVM-30A | Radiación UV | Índice UV de 0 a 11 |
| Sensor de luminosidad | Luz | |

Todos van conectados a un **Arduino Nano**.

## Cómo llega una lectura

```mermaid
sequenceDiagram
  participant A as Arduino Nano
  participant B as Backend
  participant DB as PostgreSQL
  participant V as Vigilante de avisos
  A->>B: POST /api/sensor-lecturas
  B->>DB: guarda la lectura
  B->>DB: actualiza ultimoValor, ultimaMedicion y estado "conectado"
  B->>DB: si está fuera de rango, abre una alerta (una por sensor)
  loop cada minuto
    V->>DB: busca alertas nuevas
    V-->>V: avisa por la campana, push y Telegram
  end
```

## Modelo
- **Sensor:** nombre, tipo, conexión (`HTTP` con `endpointUrl` o `MQTT` con `mqttTopic`), rango operativo, lote, sublote, cultivo y estado de conexión (`conectado`, `desconectado` o `error`).
- **Alerta:** se abre cuando una lectura sale del rango, y solo una por sensor para no llenar la bandeja. Se puede descartar.
- **Configuración global:** valores comunes para los sensores. Solo la maneja quien tiene `usuarios.gestionar`.

Ver [[IoT]] · [[Avisos]] · [[Reportes]]