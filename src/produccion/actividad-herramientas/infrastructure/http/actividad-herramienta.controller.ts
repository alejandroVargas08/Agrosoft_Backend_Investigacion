import { Body, Controller, Delete, Get, Param, ParseIntPipe, Patch, Post } from "@nestjs/common";
import { asignarActividadHerramientaUseCase } from "../../application/use-cases/asignar-actividad-herramienta.use-case";
import { listarActividadHerramientaUseCase } from "../../application/use-cases/listar-actividad-herramienta.use-case";
import { quitarActividadHerramientaUseCase } from "../../application/use-cases/quitar-actividad-herramienra.use-case";
import { reEstimarActividadHerramientaUseCase } from "../../application/use-cases/reestimar-actividad-herramienta.use.case";
import { asignarActividadHerramientaDto } from "../../application/dto/asignar-actividad-herramienta.dto";
import { reEstimarHorasActividadHerramientaDto } from "../../application/dto/reestimar-actividad-herramienta.dto";
import { AccesoActividad } from '../../../actividades/infrastructure/http/acceso-actividad.decorator';
import { PermitirEjecutor } from "../../../actividades/infrastructure/http/permitir-ejecutor.decorator";

@Controller('actividad/:actividadId/herramientas')
@AccesoActividad()
// Como en insumos: el aprendiz tambien asigna herramientas, pero solo en una
// tarea suya que siga abierta (lo revisa ActividadVisibleGuard).
@PermitirEjecutor()
    export class actividadHerramientaController {
        constructor(
            private readonly asignarHerramientaUC: asignarActividadHerramientaUseCase, 
            private readonly listarHerramientaUC: listarActividadHerramientaUseCase,
            private readonly reEstimarHerramientaUC: reEstimarActividadHerramientaUseCase,
            private readonly quitarHerramientaUC: quitarActividadHerramientaUseCase,
        ) {}

        @Post()
        asignar(@Param('actividadId', ParseIntPipe) actividadId: number,
        @Body() dto: asignarActividadHerramientaDto) {
            return this.asignarHerramientaUC.ejecutar(actividadId, dto);
        }

        @Get()
        listar(@Param('actividadId', ParseIntPipe) actividadId: number) {
            return this.listarHerramientaUC.ejecutar(actividadId);
        }

        @Patch(':id/reestimar')
        reestimar(
            @Param('actividadId', ParseIntPipe) actividadId: number,
            @Param('id', ParseIntPipe) id: number,
            @Body() dto: reEstimarHorasActividadHerramientaDto
        ) {
            return this.reEstimarHerramientaUC.ejecutar(id, dto.horasEstimadas, actividadId);
        }

        @Delete(':id')
        quitar(@Param('actividadId', ParseIntPipe) actividadId: number, @Param('id', ParseIntPipe) id: number) {
            return this.quitarHerramientaUC.ejecutar(id, actividadId);
        }
    }
