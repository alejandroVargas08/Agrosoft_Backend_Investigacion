import { Inject, Injectable } from '@nestjs/common';
import { SensorLectura } from '../../../domain/entities/sensor-lectura.entity';
import type { SensorLecturaRepositoryPort } from '../../../domain/ports/sensor-lectura.repository.port';
import { SENSOR_LECTURA_REPOSITORY_TOKEN } from '../../../domain/ports/sensor-lectura.repository.token';

@Injectable()
export class ListarLecturasPorSensorUseCase {
  constructor(
    @Inject(SENSOR_LECTURA_REPOSITORY_TOKEN)
    private readonly sensorLecturaRepository: SensorLecturaRepositoryPort,
  ) {}

  /** Ordenadas por fecha. Con `desde` solo trae las lecturas a partir de esa fecha. */
  async execute(sensorId: number, desde?: Date): Promise<SensorLectura[]> {
    return desde
      ? this.sensorLecturaRepository.listarDesde(sensorId, desde)
      : this.sensorLecturaRepository.listarPorSensorId(sensorId);
  }
}