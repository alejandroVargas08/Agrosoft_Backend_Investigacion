import { Controller, Get, Post, Delete, Body, Param, ParseIntPipe, Query, BadRequestException } from '@nestjs/common';
import { CrearSensorLecturaUseCase } from '../../../application/use-cases/sensor-lecturas/crear-sensor-lectura.use-case';
import { ObtenerSensorLecturaUseCase } from '../../../application/use-cases/sensor-lecturas/obtener-sensor-lectura.use-case';
import { ListarSensorLecturasUseCase } from '../../../application/use-cases/sensor-lecturas/listar-sensor-lecturas.use-case';
import { ListarLecturasPorSensorUseCase } from '../../../application/use-cases/sensor-lecturas/listar-lecturas-por-sensor.use-case';
import { EliminarSensorLecturaUseCase } from '../../../application/use-cases/sensor-lecturas/eliminar-sensor-lectura.use-case';
import { CrearSensorLecturaDto } from '../../../application/dto/sensor-lecturas/crear-sensor-lectura.dto';

@Controller('sensor-lecturas')
export class SensorLecturasController {
  constructor(
    private readonly crearSensorLecturaUseCase: CrearSensorLecturaUseCase,
    private readonly obtenerSensorLecturaUseCase: ObtenerSensorLecturaUseCase,
    private readonly listarSensorLecturasUseCase: ListarSensorLecturasUseCase,
    private readonly listarLecturasPorSensorUseCase: ListarLecturasPorSensorUseCase,
    private readonly eliminarSensorLecturaUseCase: EliminarSensorLecturaUseCase,
  ) {}

  @Post()
  crear(@Body() dto: CrearSensorLecturaDto) {
    return this.crearSensorLecturaUseCase.execute(dto);
  }

  @Get()
  listar() {
    return this.listarSensorLecturasUseCase.execute();
  }

  @Get('sensor/:sensorId')
  listarPorSensor(@Param('sensorId', ParseIntPipe) sensorId: number, @Query('desde') desde?: string) {
    // ?desde=2026-12-01T00:00:00Z limita el historial; sin el parametro se devuelve todo.
    let fecha: Date | undefined;
    if (desde) {
      fecha = new Date(desde);
      if (Number.isNaN(fecha.getTime())) throw new BadRequestException('El parámetro "desde" debe ser una fecha ISO 8601');
    }
    return this.listarLecturasPorSensorUseCase.execute(sensorId, fecha);
  }

  @Get(':id')
  obtener(@Param('id', ParseIntPipe) id: number) {
    return this.obtenerSensorLecturaUseCase.execute(id);
  }

  @Delete(':id')
  eliminar(@Param('id', ParseIntPipe) id: number) {
    return this.eliminarSensorLecturaUseCase.execute(id);
  }
}