import { ForbiddenException, Inject, Injectable, Logger, UnauthorizedException } from '@nestjs/common';
import type { UsuarioRepositoryPort } from '../../../domain/ports/usuario.repository.port';
import { USUARIO_REPOSITORY } from '../../../domain/ports/usuario.repository.token';
import { LoginBiometricoDto } from '../../dto/usuarios/login-biometrico.dto';
import { LoginUsuarioUseCase } from './login-usuario.use-case';

const NO_COINCIDE = 'No te reconocimos con este método. Intenta de nuevo o usa tu contraseña.';

/**
 * Ingreso con rostro, voz o postura usando los modelos de Teachable Machine.
 *
 * El reconocimiento lo hace el modelo en el equipo del usuario; aquí solo se
 * confirma que la cuenta es una de las habilitadas (BIOMETRIA_CORREOS) y que
 * la confianza alcanzó el mínimo. Por eso queda restringido a esas cuentas y
 * se puede apagar con BIOMETRIA_HABILITADA=false.
 */
@Injectable()
export class LoginBiometricoUseCase {
  private readonly logger = new Logger(LoginBiometricoUseCase.name);

  constructor(
    @Inject(USUARIO_REPOSITORY)
    private readonly usuarioRepository: UsuarioRepositoryPort,
    private readonly loginUsuario: LoginUsuarioUseCase,
  ) {}

  async ejecutar(dto: LoginBiometricoDto) {
    if ((process.env.BIOMETRIA_HABILITADA ?? 'true').toLowerCase() === 'false') {
      throw new ForbiddenException('El ingreso biométrico está desactivado.');
    }

    const correo = dto.correo.trim().toLowerCase();
    const habilitados = (process.env.BIOMETRIA_CORREOS ?? '')
      .split(',')
      .map((c) => c.trim().toLowerCase())
      .filter(Boolean);
    const minima = Number(process.env.BIOMETRIA_CONFIANZA_MINIMA ?? '0.9');

    // Mismo mensaje para todo: así no se puede averiguar qué correos están habilitados
    if (!habilitados.includes(correo) || dto.confianza < minima) {
      this.logger.warn(`Ingreso por ${dto.metodo} rechazado (${Math.round(dto.confianza * 100)} %)`);
      throw new UnauthorizedException(NO_COINCIDE);
    }

    const usuario = await this.usuarioRepository.buscarPorCorreo(correo);
    if (!usuario) {
      throw new UnauthorizedException(NO_COINCIDE);
    }

    this.logger.log(`Usuario ${usuario.obtenerId()} entró por ${dto.metodo} (${Math.round(dto.confianza * 100)} %)`);
    return this.loginUsuario.iniciarSesion(usuario);
  }
}
