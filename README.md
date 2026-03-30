# proyecto-testdisk-kali

Proyecto base para una actividad academica sobre recuperacion de datos con `Kali Linux` y `TestDisk`.

## Objetivo

Documentar de forma ordenada el proceso de verificacion, analisis y recuperacion de informacion mediante `TestDisk`, siguiendo una metodologia controlada y dejando evidencia tecnica del procedimiento.

## Alcance

Este proyecto no automatiza la recuperacion de particiones. Su finalidad es apoyar la actividad con:

- guia paso a paso;
- verificacion de la herramienta en Kali Linux;
- plantilla de evidencias;
- borrador de informe;
- checklist de buenas practicas.

## Estructura

- `docs/guia-testdisk.md`: procedimiento detallado.
- `docs/laboratorio-seguro.md`: practica controlada con una imagen de disco.
- `docs/informe-base.md`: borrador del informe academico.
- `docs/checklist-evidencias.md`: lista de evidencias sugeridas.
- `scripts/verificar-testdisk.sh`: valida si `testdisk` esta disponible en Kali.
- `scripts/crear-lab-testdisk.sh`: genera una imagen segura para practicar.
- `evidencias/`: carpeta para capturas de pantalla, notas y resultados.

## Uso

1. Abra una terminal en Kali Linux.
2. Ejecute el script de verificacion:

```bash
bash scripts/verificar-testdisk.sh
```

3. Siga el procedimiento descrito en `docs/guia-testdisk.md`.
4. Si necesita una prueba segura, genere el laboratorio:

```bash
bash scripts/crear-lab-testdisk.sh
```

5. Siga `docs/laboratorio-seguro.md`.
6. Guarde capturas y resultados en `evidencias/`.
7. Use `docs/informe-base.md` para redactar su entrega.

## Nota de seguridad

Durante la recuperacion:

- no escriba datos sobre el disco afectado;
- use otra unidad para guardar archivos recuperados;
- documente cada paso antes de modificar la tabla de particiones.
