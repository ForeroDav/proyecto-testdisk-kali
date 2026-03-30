# Laboratorio seguro con imagen de prueba

## Objetivo

Realizar una practica controlada de recuperacion de particiones con `TestDisk` sin usar un disco real del equipo.

## Escenario

El laboratorio crea dos archivos:

- una imagen sana con dos particiones Linux;
- una copia de esa imagen con la tabla de particiones corrompida.

La practica consiste en comparar ambos estados y luego abrir la imagen corrupta con `TestDisk` para ejecutar el analisis.

## Generar el laboratorio

Desde la raiz del proyecto:

```bash
bash scripts/crear-lab-testdisk.sh
```

Esto crea la carpeta `lab-output/` con:

- `lab-testdisk.img`
- `lab-testdisk-corrupt.img`
- `README.txt`

## Verificacion rapida

### Imagen sana

```bash
testdisk /list lab-output/lab-testdisk.img
```

Resultado esperado:

- se listan dos particiones Linux;
- aparecen las etiquetas `LABDATA1` y `LABDATA2`.

### Imagen corrupta

```bash
testdisk /list lab-output/lab-testdisk-corrupt.img
```

Resultado esperado:

- no se listan particiones en la salida rapida;
- la imagen queda lista para analizarse con `TestDisk`.

## Practica guiada en TestDisk

1. Ejecute:

```bash
testdisk lab-output/lab-testdisk-corrupt.img
```

2. Seleccione `[Create]`.
3. Elija la imagen corrupta.
4. Confirme el tipo de particion detectado, normalmente `Intel`.
5. Entre a `[Analyze]`.
6. Ejecute `[Quick Search]`.
7. Verifique si `TestDisk` encuentra las particiones.
8. Si hace falta, use `[Deeper Search]`.
9. No use `[Write]` sobre discos reales. En este laboratorio solo debe trabajar sobre la imagen `.img`.

## Evidencia sugerida

- salida de `testdisk /list` sobre la imagen sana;
- salida de `testdisk /list` sobre la imagen corrupta;
- captura de `[Analyze]`;
- captura de `[Quick Search]` o `[Deeper Search]`;
- hallazgos obtenidos por la herramienta.

## Criterio de seguridad

Esta prueba es segura porque trabaja sobre archivos de laboratorio en `lab-output/` y no modifica particiones reales del sistema.
