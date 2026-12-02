import { IsEmail, IsIn, IsNumber, Max, Min } from 'class-validator';

export const METODOS_BIOMETRICOS = ['rostro', 'voz', 'postura'] as const;
export type MetodoBiometrico = (typeof METODOS_BIOMETRICOS)[number];

/**
 * Lo que manda la app de escritorio cuando el modelo de Teachable Machine
 * reconoció a la persona: el correo escrito, el método usado y con cuánta
 * seguridad el modelo dijo que era ella (de 0 a 1).
 */
export class LoginBiometricoDto {
  @IsEmail()
  correo: string;

  @IsIn(METODOS_BIOMETRICOS)
  metodo: MetodoBiometrico;

  @IsNumber()
  @Min(0)
  @Max(1)
  confianza: number;
}
