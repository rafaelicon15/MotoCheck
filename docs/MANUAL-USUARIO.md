# Manual de usuario de MotoCheck

> Basado en la app 1.0.0 (build 7). Actualizado el 7 de noviembre de 2026.

MotoCheck guarda en tu teléfono el historial de una o varias motocicletas: combustible, servicios, refacciones y recordatorios. No necesitas crear una cuenta. Google Drive es opcional para respaldos y Google Calendar puede agendar mantenimientos cuando lo activas.

## Contenido

1. [Primer inicio y registro de la moto](#1-primer-inicio-y-registro-de-la-moto)
2. [Inicio y administración de motos](#2-inicio-y-administración-de-motos)
3. [Combustible](#3-combustible)
4. [Servicios y mantenimientos](#4-servicios-y-mantenimientos)
5. [Refacciones](#5-refacciones)
6. [Recordatorios](#6-recordatorios)
7. [Configuración, respaldos y calendario](#7-configuración-respaldos-y-calendario)
8. [Consejos y limitaciones](#8-consejos-y-limitaciones)
9. [Solución de problemas](#9-solución-de-problemas)

## 1. Primer inicio y registro de la moto

Al abrir MotoCheck por primera vez puedes:

- **Empezar:** usar la app sin iniciar sesión. Los datos se guardan en el teléfono.
- **Ya tengo respaldo en Google Drive:** iniciar sesión con Google para buscar y, si existe, restaurar una copia.

Si MotoCheck encuentra un respaldo, puedes restaurarlo o empezar desde cero. Restaurar reemplaza los datos locales actuales con los del respaldo.

Para registrar tu moto, ve a **Inicio** y pulsa **Agregar mi moto**. Indica marca y modelo; también puedes completar año y kilometraje actual. En **Más detalles (opcional)** puedes agregar placa, cilindrada y capacidad del tanque, además de especificar:

- Motor de 4 o 2 tiempos.
- Transmisión por cadena, cardán o CVT.
- Tipo de rin y refrigeración.
- En motores 4T: carburador o inyección, tipo de filtro de aceite, tipo y viscosidad del aceite.
- En motores 2T: lubricación Autolube, premezclado o sin aceite separado.

El perfil adapta las opciones de mantenimiento y algunas refacciones a estas características. Puedes editarlo después desde el ícono del lápiz en Inicio.

Al terminar, la tarjeta **Primeros pasos** te lleva a cargar refacciones, registrar una carga de gasolina y registrar un servicio. Puedes cerrar la tarjeta cuando quieras; también desaparece al completar los tres pasos.

## 2. Inicio y administración de motos

La barra inferior contiene cinco secciones:

1. **Inicio:** moto activa, resumen y alertas.
2. **Servicio:** historial de mantenimientos.
3. **Combustible:** cargas y estadísticas.
4. **Refacciones:** vida útil e historial de cambios.
5. **Config.:** moneda y Google Drive.

Las secciones muestran los registros de la **moto activa**. Si tienes varias, pulsa el botón de motos en Inicio para activarlas, editarlas o agregar otra. Mantén pulsada una moto de la lista para eliminarla y confirma la acción. Eliminar una moto también elimina sus cargas, servicios, refacciones e historial asociados.

Inicio puede mostrar:

- **Último km/L:** el rendimiento más reciente que se pudo calcular.
- **Próximo servicio:** los días que faltan para la fecha programada más cercana.
- **Alertas de refacciones:** piezas próximas a vencer o vencidas.

Si aún no hay moto, agrégala antes de registrar combustible, servicios o refacciones.

## 3. Combustible

En **Combustible**, pulsa **Registrar carga**. Captura la fecha, los litros y el kilometraje del odómetro. También puedes registrar el precio por litro, gasolina Regular o Premium, si usaste elevador de octanaje y su marca, y una nota.

Activa **Llené el tanque completo** cuando corresponda. Si fue una carga parcial, desactiva la opción: se guardará en el historial, pero no se usará para calcular rendimiento.

### Cómo se calcula el rendimiento

MotoCheck calcula los kilómetros recorridos desde la carga anterior y los divide entre los litros de la carga actual. Para que el resultado sea válido, las dos cargas consecutivas deben estar marcadas como tanque lleno. Por eso necesitas al menos dos cargas completas para obtener el primer km/L.

Los resultados menores de 3 o mayores de 60 km/L se marcan como posibles anomalías y no entran en las estadísticas. Revisa si faltó registrar una carga o si el kilometraje es incorrecto.

Cuando hay datos suficientes, la pantalla muestra una gráfica de eficiencia, promedio, registros, autonomía estimada (si completaste la capacidad del tanque) y una comparativa de rendimiento por gasolina o elevador de octanaje. Si hay registros de más de una categoría, aparecen filtros **Todos**, **Regular**, **Premium** y **+Octanaje** para la lista de cargas; el resumen y la gráfica siguen representando el conjunto de datos.

Cada carga se puede editar o eliminar. La eliminación solicita confirmación.

## 4. Servicios y mantenimientos

En **Servicio**, pulsa **Agregar servicio**. La pantalla precarga el kilometraje actual de la moto; verifica que sea correcto. Selecciona al menos un trabajo realizado en las categorías disponibles. Las opciones cambian según el motor, sistema de combustible y transmisión.

Puedes registrar fecha, kilometraje, costo, taller o mecánico, descripción y notas. Si seleccionas **Cambio de aceite** en una moto 4T, también puedes guardar tipo y viscosidad del aceite. En **Próximo servicio (opcional)** puedes indicar una fecha, un kilometraje o ambos.

Al guardar, MotoCheck actualiza el kilometraje de la moto si el registrado es mayor. Si encuentra refacciones que coinciden con los trabajos seleccionados, actualiza su último cambio y agrega una entrada a su historial. Los avisos por fecha se programan para tres días antes y para el día del servicio.

Los servicios se pueden editar o eliminar. La eliminación solicita confirmación.

## 5. Refacciones

En **Refacciones** puedes administrar piezas y consultar cuántos kilómetros faltan para su próximo cambio.

### Cargar refacciones comunes

Pulsa el ícono **Cargar refacciones comunes**. MotoCheck agrega una lista sugerida según el tipo de motor y transmisión y evita duplicar nombres que ya existan. Las piezas empiezan a contar desde el kilometraje actual de la moto, porque la app no conoce su historial anterior. Si sabes cuándo se cambiaron, edítalas y corrige el último kilometraje y el intervalo.

### Crear o editar una refacción

Pulsa **Nueva refacción** y captura el nombre, la categoría, el intervalo de cambio en kilómetros y el kilometraje del último cambio. Hay categorías para aceite y filtros, combustible, cadena y sprockets, clutch, distribución y motor, frenos, llantas, refrigerante, rodamientos, suspensión, sistema eléctrico y otras piezas.

Según la categoría también puedes indicar, por ejemplo, si un filtro es permanente, si el freno usa pastillas o bandas, el tipo de cadena o llanta, el tipo de barras o dónde está instalado el rodamiento. Las opciones de llanta dependen del tipo de rin de la moto.

Usa intervalos apropiados para tu motocicleta: los valores sugeridos no sustituyen el manual del fabricante.

### Registrar un cambio o limpieza

Pulsa **Registrar cambio** en la pieza y confirma el kilometraje (se propone el actual de la moto). Puedes agregar el costo. MotoCheck actualiza el último cambio, agrega el registro al historial y, si hace falta, actualiza el kilometraje de la moto.

- Un filtro metálico permanente ofrece **Registrar limpieza** y no genera alertas de reemplazo.
- El aceite de una moto 2T puede aparecer como **Registrar recarga**.
- Al registrar una cadena, la app pregunta si también cambiaste piñón, corona o gomas del porta corona; confirma solo lo que realmente se reemplazó.

El historial de cambios permite editar o eliminar entradas. Las piezas también se pueden editar o eliminar; la eliminación solicita confirmación.

### Estados y alertas

El cálculo es: último cambio + intervalo − kilometraje actual.

- **OK:** faltan más de 500 km.
- **PRÓXIMA:** faltan 500 km o menos.
- **VENCIDA:** el kilometraje actual alcanzó o superó el intervalo.

Inicio muestra las piezas que ya están dentro del rango de alerta.

## 6. Recordatorios

MotoCheck puede enviar notificaciones locales si el sistema operativo lo permite y concediste el permiso:

- Servicios programados por fecha: tres días antes y el día indicado, aproximadamente a las 9:00.
- Servicios y refacciones por kilometraje: aviso agrupado al entrar en el rango de 500 km o al vencer.

Las alertas por kilometraje dependen del odómetro guardado en la app. MotoCheck no lee el odómetro, no usa GPS para calcular kilómetros y no vigila el recorrido en segundo plano. Actualiza el kilometraje al registrar cargas, servicios o cambios para mantener las alertas al día.

## 7. Configuración, respaldos y calendario

### Moneda

En **Config.**, elige una moneda para mostrar costos. La app puede proponer una según la región del teléfono. Cambiar la moneda modifica el símbolo mostrado; **no convierte** importes ya registrados.

### Google Drive

En **Respaldo en Google Drive**, pulsa **Conectar con Google** para activar la cuenta. Después puedes:

- **Respaldar ahora:** guardar una copia en el espacio privado de MotoCheck en tu Drive.
- **Restaurar:** reemplazar los datos locales por la copia de Drive, previa confirmación.
- **Desconectar:** cerrar la sesión de Drive; los datos que ya están en el teléfono permanecen allí.

Con una cuenta conectada, la app intenta respaldar los cambios automáticamente. Revisa **Último respaldo** para confirmar cuándo se guardó la última copia. Un respaldo no es una sincronización en tiempo real entre teléfonos.

Antes de restaurar, confirma que elegiste la cuenta correcta y que quieres reemplazar los datos locales. Si los datos locales son importantes, respáldalos primero.

### Google Calendar

En **Google Calendar**, activa **Agendar mantenimientos** y concede el permiso cuando Google lo solicite. MotoCheck crea y actualiza eventos de día completo en tu calendario principal para servicios que tengan una próxima fecha indicada. Los recordatorios locales de MotoCheck continúan funcionando por separado.

Al desactivar la opción se detienen las futuras actualizaciones; los eventos ya creados permanecen en Google Calendar. No se envían notas, costos ni placas a Calendar.

## 8. Consejos y limitaciones

- Registra el kilometraje del odómetro de forma precisa y consistente.
- Para calcular km/L, marca como completas las cargas que realmente llenaron el tanque y registra todas las cargas intermedias.
- Ajusta intervalos de servicio y refacciones según el manual de tu motocicleta o la recomendación de un mecánico calificado.
- Los datos se guardan localmente; si cambias o pierdes el teléfono, usa Google Drive para respaldarlos y restaurarlos.
- No hay sincronización en tiempo real entre dispositivos ni lectura automática del odómetro.
- La app no exporta actualmente el historial a PDF o CSV y no administra documentos como seguro o verificación.

## 9. Solución de problemas

**No aparece el km/L:** registra dos cargas consecutivas de tanque lleno, revisa los litros y verifica que el odómetro aumente correctamente.

**No aparecen alertas de refacciones:** carga o agrega refacciones, verifica sus intervalos y actualiza el kilometraje de la moto. Los filtros permanentes no generan alertas de reemplazo.

**No recibo notificaciones:** comprueba que MotoCheck tenga permiso de notificaciones en los ajustes del teléfono. La disponibilidad y puntualidad también dependen del sistema operativo y sus políticas de ahorro de batería.

**No encuentro mi respaldo:** verifica que iniciaste sesión con la misma cuenta de Google usada para crearlo. En Configuración puedes volver a intentar restaurar; si no existe una copia, conserva los datos locales y crea un respaldo nuevo.

**Google no acepta el inicio de sesión en Android:** la configuración OAuth debe tener el paquete `com.motocheck.motocheck` y la huella SHA-1 de la firma de esta instalación. La firma de depuración y la firma de Google Play son distintas.
