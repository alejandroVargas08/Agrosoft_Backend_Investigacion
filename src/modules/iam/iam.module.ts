import { SemillaIamService } from './infrastructure/services/semilla-iam.service';
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { JwtModule } from '@nestjs/jwt';
import { PassportModule } from '@nestjs/passport';
import { ConfigModule, ConfigService } from '@nestjs/config';

//Usuario
import { UsuarioOrmEntity } from './infrastructure/persistence/entities/usuario.orm-entity';
import { UsuarioRepository } from './infrastructure/persistence/repositories/usuario.repository';
import { UsuarioController } from './infrastructure/http/controllers/usuarios.controller';
import { CrearUsuarioUseCase } from './application/use-cases/usuarios/crear-usuario.use-case';
import { ActualizarUsuarioUseCase } from './application/use-cases/usuarios/actualizar-usuario.use-case';
import { LoginUsuarioUseCase } from './application/use-cases/usuarios/login-usuario.use-case';
import { VerificarLoginDosPasosUseCase } from './application/use-cases/usuarios/verificar-login-dos-pasos.use-case';
import { EliminarUsuarioUseCase } from './application/use-cases/usuarios/eliminar-usuario.use-case';
import { USUARIO_REPOSITORY } from './domain/ports/usuario.repository.token';
import { ListarUsuariosUseCase } from './application/use-cases/usuarios/listar-usuarios.use-case';
import { ObtenerUsuarioUseCase } from './application/use-cases/usuarios/obtener-usuario.use-case';
import { CambiarAvatarUseCase } from './application/use-cases/usuarios/cambiar-avatar.use-case';
import { AdministrarUsuarioUseCase } from './application/use-cases/usuarios/administrar-usuario.use-case';
import { AccesoAprendicesService } from './application/services/acceso-aprendices.service';

// Rostro
import { ReconocimientoRostroService } from './infrastructure/services/reconocimiento-rostro.service';
import { LoginRostroUseCase } from './application/use-cases/usuarios/login-rostro.use-case';
import { LoginBiometricoUseCase } from './application/use-cases/usuarios/login-biometrico.use-case';

// Rol
import { RolOrmEntity } from './infrastructure/persistence/entities/rol.orm-entity';
import { RolRepository } from './infrastructure/persistence/repositories/rol.repository';
import { RolController } from './infrastructure/http/controllers/roles.controller';
import { ROL_REPOSITORY } from './domain/ports/rol.repository.token';

// Permiso
import { PermisoOrmEntity } from './infrastructure/persistence/entities/permiso.orm-entity';
import { PermisoRepository } from './infrastructure/persistence/repositories/permiso.repository';
import { PermisoController } from './infrastructure/http/controllers/permisos.controller';
import { PERMISO_REPOSITORY } from './domain/ports/permiso.repository.token';

//Rol Permiso
import { RolPermisoOrmEntity } from './infrastructure/persistence/entities/rol-permiso.orm-entity';
import { RolPermisoRepository } from './infrastructure/persistence/repositories/rol-permiso.repository';
import { RolPermisosController } from './infrastructure/http/controllers/rol-permisos.controller';
import { AsignarRolPermisoUseCase } from './application/use-cases/rol-permisos/asignar-rol-permiso.use-case';
import { ListarPermisosPorRolUseCase } from './application/use-cases/rol-permisos/listar-permisos-por-rol.use-case';
import { EliminarRolPermisoUseCase } from './application/use-cases/rol-permisos/eliminar-rol-permiso.use-case';
import { ROL_PERMISO_REPOSITORY } from './domain/ports/rol-permiso.repository.token';

//Usuario Permiso
import { UsuarioPermisoOrmEntity } from './infrastructure/persistence/entities/usuario-permiso.orm-entity';
import { UsuarioPermisoRepository } from './infrastructure/persistence/repositories/usuario-permiso.repository';
import { UsuarioPermisoController } from './infrastructure/http/controllers/usuario-permisos.controller';
import { AsignarUsuarioPermisoUseCase } from './application/use-cases/usuario-permisos/asignar-usuario-permiso.use-case';
import { ListarPermisosPorUsuarioUseCase } from './application/use-cases/usuario-permisos/listar-permisos-por-usuario.use-case';
import { EliminarUsuarioPermisoUseCase } from './application/use-cases/usuario-permisos/eliminar-usuario-permiso.use-case';
import { USUARIO_PERMISO_REPOSITORY } from './domain/ports/usuario-permiso.repository.token';

//Esto hace parte a lo del rol
import { CrearRolUseCase } from './application/use-cases/roles/crear-rol.use-case';
import { ListarRolesUseCase } from './application/use-cases/roles/listar-roles.use-case';
import { ActualizarRolUseCase } from './application/use-cases/roles/actualizar-rol.use-case';
import { EliminarRolUseCase } from './application/use-cases/roles/eliminar-rol.use-case';

import { CrearPermisoUseCase } from './application/use-cases/permisos/crear-permiso.use-case';
import { ActualizarPermisoUseCase } from './application/use-cases/permisos/actualizar-permiso.use-case';
import { EliminarPermisoUseCase } from './application/use-cases/permisos/eliminar-permiso.use-case';
import { ListarPermisosUseCase } from './application/use-cases/permisos/listar-permisos.use-case';

// JWT / Tokens
import { TOKEN_SERVICE } from './domain/ports/token.service.port';
import { JwtTokenService } from './infrastructure/services/jwt-token.service';
import { JwtStrategy } from './infrastructure/http/strategies/jwt.strategy';

//Lo del email
import { EmailCodesController } from './infrastructure/http/controllers/email-codes.controller';
import { GenerarCodigoUseCase } from './application/use-cases/email-codes/generar-codigo.usecase';
import { VerificarCodigoUseCase } from './application/use-cases/email-codes/verificar-codigo.usecase';
import { RestablecerContrasenaUseCase } from './application/use-cases/email-codes/restablecer-contrasena.usecase';
import { EMAIL_CODE_REPOSITORY } from './domain/ports/email-code.repository.token';
import { EmailCodeRepositoryImpl } from './infrastructure/persistence/repositories/email-code.repository.impl';
import { EmailCodeOrmEntity } from './infrastructure/persistence/entities/email-code.orm-entity';
import { MailerService } from './infrastructure/services/mailer.services';

// Programa de formacion
import { ProgramaFormacionOrmEntity } from './infrastructure/persistence/entities/programa-formacion.orm-entity';
import { ProgramaFormacionRepository } from './infrastructure/persistence/repositories/programa-formacion.repository';
import { PROGRAMA_FORMACION_REPOSITORY } from './domain/ports/programa-formacion.repository.token';
import { GestionarProgramasFormacionUseCase } from './application/use-cases/programa-formacion/gestionar-programas-formacion.use-case';
import { ProgramasFormacionController } from './infrastructure/http/controllers/programas-formacion.controller';
import { CodigoInvitacionOrmEntity } from './infrastructure/persistence/entities/codigo-invitacion.orm-entity';
import { CodigoInvitacionRepository } from './infrastructure/persistence/repositories/codigo-invitacion.repository';
import { CODIGO_INVITACION_REPOSITORY } from './domain/ports/codigo-invitacion.repository.token';
import { CodigoInvitacionUseCase } from './application/use-cases/programa-formacion/codigo-invitacion.use-case';
import { CodigoInvitacionController } from './infrastructure/http/controllers/codigo-invitacion.controller';

// Acceso por ficha y permisos
import { UsuarioProgramaOrmEntity } from './infrastructure/persistence/entities/usuario-programa.orm-entity';
import { UsuarioProgramaRepository } from './infrastructure/persistence/repositories/usuario-programa.repository';
import { USUARIO_PROGRAMA_REPOSITORY } from './domain/ports/usuario-programa.repository.token';
import { CONTEXTO_ACCESO_TOKEN } from './domain/ports/contexto-acceso.token';
import { ContextoAccesoService } from './infrastructure/services/contexto-acceso.service';
import { GestionarProgramasACargoUseCase } from './application/use-cases/usuario-programas/gestionar-programas-a-cargo.use-case';
import { UsuarioProgramasController } from './infrastructure/http/controllers/usuario-programas.controller';
import { MiAccesoController } from './infrastructure/http/controllers/mi-acceso.controller';
import { PermisosGuard } from './infrastructure/http/guards/permisos.guard';

@Module({
  imports: [
    ConfigModule,
    TypeOrmModule.forFeature([
      CodigoInvitacionOrmEntity,
      UsuarioOrmEntity,
      RolOrmEntity,
      PermisoOrmEntity,
      RolPermisoOrmEntity,
      UsuarioPermisoOrmEntity,
      EmailCodeOrmEntity,
      ProgramaFormacionOrmEntity,
      UsuarioProgramaOrmEntity,
    ]),
    PassportModule,
    JwtModule.registerAsync({
      imports: [ConfigModule],
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        secret: config.get<string>('JWT_SECRET'),
        signOptions: {
          expiresIn: config.get<string>('JWT_EXPIRES_IN') ?? '1d',
        } as any,
      }),
    }),
  ],
  controllers: [
    UsuarioController,
    RolController,
    PermisoController,
    RolPermisosController,
    UsuarioPermisoController,
    EmailCodesController,
    UsuarioProgramasController,
    MiAccesoController,
    ProgramasFormacionController,
    CodigoInvitacionController,
  ],
  providers: [
    // Crea los roles y permisos que falten al arrancar
    SemillaIamService,
    // Usuario
    LoginRostroUseCase,
    LoginBiometricoUseCase,
    ReconocimientoRostroService,
    CrearUsuarioUseCase,
    ActualizarUsuarioUseCase,
    LoginUsuarioUseCase,
    VerificarLoginDosPasosUseCase,
    EliminarUsuarioUseCase,
    ListarUsuariosUseCase,
    ObtenerUsuarioUseCase,
    CambiarAvatarUseCase,
    AdministrarUsuarioUseCase,
    { provide: USUARIO_REPOSITORY, useClass: UsuarioRepository },

    // Rol
    CrearRolUseCase,
    ListarRolesUseCase,
    ActualizarRolUseCase,
    EliminarRolUseCase,
    { provide: ROL_REPOSITORY, useClass: RolRepository },

    // Permiso
    CrearPermisoUseCase,
    ActualizarPermisoUseCase,
    EliminarPermisoUseCase,
    ListarPermisosUseCase,
    { provide: PERMISO_REPOSITORY, useClass: PermisoRepository },

    AccesoAprendicesService,

    // RolPermiso
    AsignarRolPermisoUseCase,
    ListarPermisosPorRolUseCase,
    EliminarRolPermisoUseCase,
    { provide: ROL_PERMISO_REPOSITORY, useClass: RolPermisoRepository },

    // UsuarioPermiso
    AsignarUsuarioPermisoUseCase,
    ListarPermisosPorUsuarioUseCase,
    EliminarUsuarioPermisoUseCase,
    { provide: USUARIO_PERMISO_REPOSITORY, useClass: UsuarioPermisoRepository },

    // Programa de Formacion
    { provide: PROGRAMA_FORMACION_REPOSITORY, useClass: ProgramaFormacionRepository },
    GestionarProgramasFormacionUseCase,

    // Codigo de invitacion a la ficha
    { provide: CODIGO_INVITACION_REPOSITORY, useClass: CodigoInvitacionRepository },
    CodigoInvitacionUseCase,

    // JWT / Tokens
    { provide: TOKEN_SERVICE, useClass: JwtTokenService },
    JwtStrategy,

    //Lo del email
    { provide: EMAIL_CODE_REPOSITORY, useClass: EmailCodeRepositoryImpl },
    MailerService,
    GenerarCodigoUseCase,
    VerificarCodigoUseCase,
    RestablecerContrasenaUseCase,

    // Acceso por ficha y permisos
    { provide: USUARIO_PROGRAMA_REPOSITORY, useClass: UsuarioProgramaRepository },
    { provide: CONTEXTO_ACCESO_TOKEN, useClass: ContextoAccesoService },
    GestionarProgramasACargoUseCase,
    PermisosGuard,
  ],
  exports: [
    AccesoAprendicesService,
    USUARIO_REPOSITORY,
    ROL_REPOSITORY,
    PERMISO_REPOSITORY,
    PROGRAMA_FORMACION_REPOSITORY,
    CONTEXTO_ACCESO_TOKEN,
    PermisosGuard,
    LoginUsuarioUseCase,
  ],
})
export class IamModule {}