import { Inject, Injectable, NotFoundException } from '@nestjs/common';
import type { ConversacionIARepositoryPort } from '../../domain/ports/conversacion-ia.repository.port';
import type { MensajeIARepositoryPort } from '../../domain/ports/mensaje-ia.repository.port';
import type { IaProviderPort } from '../../domain/ports/ia-provider.port';
import { CONVERSACION_IA_REPOSITORY } from '../../domain/ports/conversacion-ia.repository.token';
import { MENSAJE_IA_REPOSITORY } from '../../domain/ports/mensaje-ia.repository.token';
import { PoliticaPersistenciaMensajesService } from '../services/politica-persistencia-mensajes.service';
import { ahoraEnColombia, primerMensaje } from '../services/hora-colombia';

const CONTEXTO_SISTEMA =
  'Eres AgroBot, el asistente agrícola de AgroSoft, la plataforma del SENA para gestionar la unidad productiva. ' +
  'Responde en español, de forma clara, breve y práctica sobre cultivos, plagas, tratamientos, manejo agrícola y los datos de la finca.';
const FORMATO =
  'FORMATO OBLIGATORIO: escribe en texto plano. No uses Markdown: nada de asteriscos, negritas, cursivas, numerales (#), ' +
  'tablas ni bloques de código. No uses emojis ni iconos. Para listas, empieza cada línea con un guion y un espacio.';
const INSTRUCCION_IMAGENES =
  'El usuario te envía una o varias imágenes (cultivos, hojas, frutos, plagas, enfermedades o suelo). ' +
  'Describe lo que observas y, si aplica, indica posibles causas y recomendaciones de manejo. ' +
  'Si la imagen no permite concluir algo, dilo sin inventar.';
const SIN_DATOS_DE_LA_FINCA =
  'En esta consulta NO tienes datos de la finca. Nunca inventes cifras, montos, tareas, lotes, cultivos, sensores ni nombres. ' +
  'Si preguntan por datos de la finca, di que no tienes esa información en este momento y responde solo con conocimiento agrícola general.';
const CONVERSACION_EN_CURSO =
  'La conversación ya está en curso y ya saludaste: NO vuelvas a saludar ni a decir "hola" ni el nombre del usuario al inicio. Ve directo a la respuesta.';
const SALUDO_INICIAL = /^\s*[¡!]?\s*(hola|buen[oa]s\s+(d[ií]as|tardes|noches)|saludos)\b[^.!?\n]*[.!?]?\s*/i;
const PREFIJO_DATA_URI = /^data:image\/[a-zA-Z0-9.+-]+;base64,/;
const MAX_MENSAJES_HISTORIAL = 12;

@Injectable()
export class EnviarImagenesConversacionUseCase {
  constructor(
    @Inject(CONVERSACION_IA_REPOSITORY) private readonly conversaciones: ConversacionIARepositoryPort,
    @Inject(MENSAJE_IA_REPOSITORY) private readonly mensajes: MensajeIARepositoryPort,
    @Inject('IaProviderPort') private readonly iaProvider: IaProviderPort,
    private readonly politica: PoliticaPersistenciaMensajesService,
  ) {}

  async ejecutar(props: {
    conversacionId: number;
    imagenes: string[];
    mensaje: string;
    contexto?: string;
    tuvoDatos?: boolean;
  }): Promise<{ respuesta: string; guardado: boolean }> {
    const conversacion = await this.conversaciones.buscarPorId(props.conversacionId);
    if (!conversacion) throw new NotFoundException('Conversación no encontrada');

    const imagenes = props.imagenes.map((imagen) => imagen.replace(PREFIJO_DATA_URI, ''));
    const cantidadImagenes = imagenes.length;

    const historialPrevio = await this.mensajes.listarPorConversacion(props.conversacionId);
    const enCurso =
      historialPrevio.length > 0 ||
      conversacion.obtenerActualizadoEn().getTime() - conversacion.obtenerCreadoEn().getTime() > 1000;

    const historialTexto = historialPrevio
      .slice(-MAX_MENSAJES_HISTORIAL)
      .map((m) => {
        const contenido = m.tieneImagenesAdjuntas()
          ? `${m.obtenerContenido()} [adjuntó ${m.obtenerCantidadImagenes()} imagen(es)]`
          : m.obtenerContenido();
        return `${m.obtenerRol() === 'user' ? 'Usuario' : 'AgroBot'}: ${contenido}`;
      })
      .join('\n');

    const prompt = [
      CONTEXTO_SISTEMA,
      FORMATO,
      INSTRUCCION_IMAGENES,
      `Fecha y hora actual en Colombia: ${ahoraEnColombia().texto}.`,
      enCurso ? CONVERSACION_EN_CURSO : primerMensaje(ahoraEnColombia().saludo),
      props.contexto ?? SIN_DATOS_DE_LA_FINCA,
      historialTexto ? `Conversación previa:\n${historialTexto}` : '',
      `Consulta del usuario: ${props.mensaje}`,
    ]
      .filter((parte) => parte.length > 0)
      .join('\n\n');

    const respuesta = this.limpiarSaludo(await this.iaProvider.analizarImagenes(imagenes, prompt), enCurso);

    const guardar = this.politica.debeGuardar({
      mensaje: props.mensaje,
      respuesta,
      tuvoDatos: props.tuvoDatos ?? false,
      tieneImagenes: true,
    });

    if (guardar) {
      await this.mensajes.crear({
        conversacionId: props.conversacionId,
        rol: 'user',
        contenido: props.mensaje,
        tieneImagenes: true,
        cantidadImagenes,
      });
      await this.mensajes.crear({
        conversacionId: props.conversacionId,
        rol: 'assistant',
        contenido: respuesta,
      });
    }

    conversacion.tocar();
    await this.conversaciones.guardar(conversacion);

    return { respuesta, guardado: guardar };
  }

  private limpiarSaludo(respuesta: string, enCurso: boolean): string {
    if (!enCurso) return respuesta;
    const sinSaludo = respuesta.replace(SALUDO_INICIAL, '').trimStart();
    if (sinSaludo.length === 0) return respuesta;
    return sinSaludo.charAt(0).toUpperCase() + sinSaludo.slice(1);
  }
}
