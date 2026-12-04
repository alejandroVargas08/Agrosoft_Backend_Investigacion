import { Injectable, Logger, OnApplicationBootstrap } from '@nestjs/common';
import { InjectDataSource } from '@nestjs/typeorm';
import { DataSource, ILike } from 'typeorm';

import { TipoSensorOrmEntity } from '../entities/tipo-sensor.orm-entity';
import { SensorOrmEntity } from '../entities/sensor.orm-entity';

const MQTT_TOPIC_ESTACION = 'agrosoft/janier-7f3k/telemetria';
const TTL_MINUTOS_POR_DEFECTO = 5;

const TIPOS_SENSOR_SEED = [
  { nombre: 'Temperatura ambiente', unidad: '°C', decimales: 1 },
  { nombre: 'Humedad relativa', unidad: '%', decimales: 1 },
  { nombre: 'Humedad del suelo', unidad: '%', decimales: 0 },
  { nombre: 'Indice UV', unidad: '', decimales: 1 },
];

const SENSORES_SEED = [
  { nombre: 'Temperatura estación', tipo: 'Temperatura ambiente', min: 15, max: 32 },
  { nombre: 'Humedad aire estación', tipo: 'Humedad relativa', min: 40, max: 85 },
  { nombre: 'Humedad suelo estación', tipo: 'Humedad del suelo', min: 30, max: 80 },
  { nombre: 'UV estación', tipo: 'Indice UV', min: 0, max: 8 },
];

/**
 * Crea los tipos de sensor y los sensores de la estación si no existen.
 * Es idempotente: busca por nombre (incluyendo registros eliminados lógicamente,
 * para no resucitar algo que se borró a propósito).
 * Creador: la usuaria Maira con rol Administrador.
 */
@Injectable()
export class IotEstacionSeed implements OnApplicationBootstrap {
  private readonly logger = new Logger(IotEstacionSeed.name);

  constructor(@InjectDataSource() private readonly dataSource: DataSource) {}

  async onApplicationBootstrap(): Promise<void> {
    try {
      await this.ejecutar();
    } catch (error) {
      this.logger.error('Error ejecutando el seed de la estación IoT', error as Error);
    }
  }

  private async ejecutar(): Promise<void> {
    const tiposRepo = this.dataSource.getRepository(TipoSensorOrmEntity);
    const sensoresRepo = this.dataSource.getRepository(SensorOrmEntity);

    const tiposPorNombre = new Map<string, TipoSensorOrmEntity>();
    for (const t of TIPOS_SENSOR_SEED) {
      let tipo = await tiposRepo.findOne({ where: { nombre: ILike(t.nombre) }, withDeleted: true });
      if (!tipo) {
        tipo = await tiposRepo.save(
          tiposRepo.create({ ...t, descripcion: null, imagen: null, ttlMinutos: TTL_MINUTOS_POR_DEFECTO }),
        );
        this.logger.log(`Tipo de sensor creado: ${t.nombre}`);
      }
      tiposPorNombre.set(t.nombre, tipo);
    }

    const filas: { id: number }[] = await this.dataSource.query(
      `SELECT u.id FROM usuarios u
         JOIN roles r ON r.id = u.rol_id
        WHERE u.nombre ILIKE 'Maira' AND r.nombre = 'Administrador' AND u.eliminado_en IS NULL
        ORDER BY u.id LIMIT 1`,
    );
    const creadorId = filas[0]?.id;
    if (!creadorId) {
      this.logger.warn('No existe la usuaria Maira (Administrador); se omite la creación de sensores de la estación.');
      return;
    }

    for (const s of SENSORES_SEED) {
      const existe = await sensoresRepo.findOne({ where: { nombreSensor: ILike(s.nombre) }, withDeleted: true });
      if (existe) continue;

      const tipo = tiposPorNombre.get(s.tipo);
      if (!tipo || tipo.eliminadoEn) continue;

      await sensoresRepo.save(
        sensoresRepo.create({
          nombreSensor: s.nombre,
          tipoSensorId: tipo.id,
          protocolo: 'MQTT',
          endpointUrl: null,
          mqttTopic: MQTT_TOPIC_ESTACION,
          valorMinimoSensor: s.min,
          valorMaximoSensor: s.max,
          activo: true,
          creadoPorUsuarioId: creadorId,
        }),
      );
      this.logger.log(`Sensor creado: ${s.nombre}`);
    }
  }
}
