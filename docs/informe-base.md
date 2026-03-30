# Informe base: Recuperacion de informacion con Kali Linux y TestDisk

## Titulo sugerido

Proceso de recuperacion de informacion mediante Kali Linux y TestDisk

## Introduccion

La recuperacion de datos es una actividad critica cuando se presentan perdidas de informacion derivadas de eliminacion accidental, dano en particiones o fallos logicos del sistema de archivos. Herramientas como `TestDisk` permiten analizar discos, detectar particiones perdidas y recuperar estructuras o archivos, siempre que el procedimiento se ejecute con cuidado para no sobrescribir la informacion.

## Objetivo general

Aplicar un procedimiento de recuperacion de informacion con `TestDisk` en un entorno controlado, verificando la presencia de la herramienta en `Kali Linux` y documentando cada fase del proceso.

## Objetivos especificos

- Verificar la disponibilidad de `TestDisk` en Kali Linux.
- Analizar un disco o particion para identificar estructuras perdidas.
- Recuperar particiones o archivos usando las opciones de analisis de la herramienta.
- Documentar los resultados y buenas practicas del procedimiento.

## Requisitos previos

Para el desarrollo de la actividad fue necesario contar con `Kali Linux`, permisos administrativos, la herramienta `TestDisk` instalada y una ubicacion segura distinta del disco afectado para almacenar la informacion recuperada. Adicionalmente, se considero como buena practica evitar cualquier escritura innecesaria sobre la unidad comprometida.

## Desarrollo del procedimiento

Primero se verifico la disponibilidad de `TestDisk` en el sistema. Posteriormente, se ejecuto la herramienta con permisos adecuados y se creo un archivo de registro para dejar trazabilidad del proceso. Luego se selecciono el disco objetivo y se confirmo el tipo de tabla de particion detectado automaticamente.

En la fase de analisis se utilizo la opcion `[Analyze]` y despues `[Quick Search]` para identificar particiones perdidas. Cuando el analisis rapido no fue suficiente, se recur rio a `[Deeper Search]`, lo que permitio ampliar el alcance de la busqueda. Una vez identificadas las particiones esperadas, se evaluo su tipo y estado antes de considerar la escritura de la nueva tabla.

Cuando la particion recuperada fue visible para el sistema, se verifico si los archivos estaban disponibles. En caso contrario, se utilizo la ruta `[Advanced]` y luego `[List]` para explorar la estructura del sistema de archivos y copiar los elementos necesarios a una ubicacion segura diferente.

## Resultados esperados

- Deteccion de particiones perdidas o inconsistentes.
- Recuperacion de la tabla de particiones o de archivos individuales.
- Verificacion de integridad basica de la informacion recuperada.
- Registro de evidencias del procedimiento realizado.

## Riesgos y precauciones

El principal riesgo del proceso es sobrescribir datos aun recuperables. Por esta razon, no se debe guardar informacion nueva en el disco afectado mientras se realiza la recuperacion. Tambien es importante confirmar cuidadosamente las opciones antes de escribir una tabla de particiones o copiar archivos.

## Conclusion

`TestDisk` es una herramienta util para recuperar informacion y estructuras de disco en escenarios de perdida logica de datos. Su efectividad depende tanto del estado del disco como del rigor del procedimiento. La verificacion previa del entorno, el uso adecuado de las opciones de analisis y la copia de archivos hacia una ubicacion diferente son factores clave para lograr una recuperacion segura.

## Anexos

Inserte aqui las capturas de pantalla y la evidencia reunida en la carpeta `evidencias/`.
