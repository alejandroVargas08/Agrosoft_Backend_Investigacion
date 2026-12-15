import { Inject, Injectable, NotFoundException } from '@nestjs/common';
import { promises as fs } from 'fs';
import * as path from 'path';
import type { UsuarioRepositoryPort } from '../../../domain/ports/usuario.repository.port';

/** Carpeta publica de las fotos de perfil (main.ts sirve /uploads). */
export const CARPETA_AVATARES = path.join(process.cwd(), 'uploads', 'avatares');
export const RUTA_AVATARES = '/uploads/avatares/';

/**
 * Cambia (o quita, con null) la foto de perfil del usuario. La foto anterior
 * se borra del disco para no acumular archivos huerfanos.
 */
@Injectable()
export class CambiarAvatarUseCase {
  constructor(
    @Inject('USUARIO_REPOSITORY')
    private readonly usuarioRepository: UsuarioRepositoryPort,
  ) {}

  async ejecutar(usuarioId: number, nuevaRuta: string | null): Promise<void> {
    const usuario = await this.usuarioRepository.buscarPorId(usuarioId);
    if (!usuario) throw new NotFoundException(`Usuario con id ${usuarioId} no encontrado`);

    const anterior = usuario.obtenerAvatarUrl();
    usuario.cambiarAvatar(nuevaRuta);
    await this.usuarioRepository.actualizar(usuario);

    if (anterior && anterior !== nuevaRuta && anterior.startsWith(RUTA_AVATARES)) {
      const archivo = path.join(CARPETA_AVATARES, path.basename(anterior));
      await fs.unlink(archivo).catch(() => undefined);
    }
  }
}
