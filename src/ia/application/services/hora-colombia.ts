/** Hora de Colombia: el modelo no sabe qué hora es y saludaba "Buenos días" en la tarde. */
export const ahoraEnColombia = () => {
  const ahora = new Date();
  const hora = Number(
    new Intl.DateTimeFormat('es-CO', { timeZone: 'America/Bogota', hour: 'numeric', hourCycle: 'h23' }).format(ahora),
  );
  const saludo = hora >= 5 && hora < 12 ? 'Buenos días' : hora >= 12 && hora < 19 ? 'Buenas tardes' : 'Buenas noches';
  const texto = new Intl.DateTimeFormat('es-CO', {
    timeZone: 'America/Bogota', weekday: 'long', day: 'numeric', month: 'long', year: 'numeric', hour: 'numeric', minute: '2-digit',
  }).format(ahora);
  return { saludo, texto };
};

export const primerMensaje = (saludo: string) =>
  `Es el primer mensaje de esta conversación: saluda al usuario por su nombre una sola vez al inicio, empezando con "${saludo}".`;
