---
tags: [arquitectura]
---
# Visión general

## Stack
- **NestJS** con TypeScript
- **PostgreSQL** con TypeORM (zona horaria de la sesión: `America/Bogota`)
- **Ollama** como IA local (modelo de texto y modelo de visión)
- **Firebase** para notificaciones push
- **Telegram** con un bot propio

## Organización
Cada módulo sigue una arquitectura hexagonal:
- `domain/`: entidades, value objects, puertos y servicios de dominio
- `application/`: casos de uso y DTO
- `infrastructure/`: controladores HTTP, persistencia (entidades ORM, repositorios y mappers) y adaptadores externos

Algunos módulos escriben la carpeta como `infraestructure`: iot, wiki-epas y drones.

## Diagrama

```mermaid
flowchart LR
  subgraph Clientes
    W[App web]
    E[App escritorio<br/>Avalonia]
    M[App móvil<br/>Android / iOS]
    T[Bot Telegram]
  end
  subgraph Campo
    S[Arduino Nano<br/>DHT22 · UVM-30A · luz]
    D[DJI Mavic 3M]
  end
  W & E & M -->|HTTP /api + JWT| API[Backend NestJS]
  T <--> API
  S -->|POST /api/sensor-lecturas| API
  D -->|fotos multiespectrales| API
  API --> DB[(PostgreSQL)]
  API --> O[Ollama]
  API --> F[Firebase push]
  API --> X[APIs externas<br/>Open-Meteo · SoilGrids · OSM<br/>Esri · Google Maps · AgroVision]
```

← [[00 Inicio]]