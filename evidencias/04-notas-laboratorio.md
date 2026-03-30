# Notas del laboratorio

## Evidencias generadas automaticamente

- `01-verificacion-testdisk.txt`: confirma que `TestDisk` esta instalado y muestra su version.
- `02-imagen-sana.txt`: salida de `testdisk /list` sobre la imagen de laboratorio sin corrupcion.
- `03-imagen-corrupta.txt`: salida de `testdisk /list` sobre la imagen con tabla corrompida.

## Interpretacion breve

- La imagen sana presenta dos particiones Linux etiquetadas como `LABDATA1` y `LABDATA2`.
- La imagen corrupta no lista particiones en la revision rapida, lo que reproduce un escenario de perdida de tabla de particiones.
- Este estado permite usar `TestDisk` de manera segura sobre un archivo `.img` en lugar de un disco real.

## Evidencia manual pendiente

Para completar la actividad academica, agregue capturas de pantalla de:

- apertura de `TestDisk`;
- seleccion de la imagen corrupta;
- opcion `[Analyze]`;
- resultado de `[Quick Search]` o `[Deeper Search]`.
