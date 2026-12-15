export class PerfilUsuarioResponseDto {
  id: number;
  nombre: string;
  apellido: string;
  identificacion: string;
  /** Se llama `correo`, como en todo lo que sale de UsuarioPublico. */
  correo: string;
  telefono: string;
  ubicacion: string | null;
  estado: string;
  correoVerificado: boolean;
  /** Verificacion en dos pasos al iniciar sesion. */
  dosPasosActivo: boolean;
  rolId: number;
  /** El nombre del rol, para no obligar al frontend a resolverlo. */
  rol: string | null;
  /** Ruta de la foto de perfil (/uploads/avatares/...), o null si no tiene. */
  avatarUrl: string | null;
  programaFormacion: {
    nombre: string;
    tipo: string;
    ficha: string;
    fechaInicio: Date;
    fechaFin: Date;
    estado: string;
  } | null;
}