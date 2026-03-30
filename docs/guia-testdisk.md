# Guia de recuperacion con TestDisk

## 1. Requisitos previos

1. Instalar `Kali Linux` en el equipo o usar una maquina virtual.
2. Instalar `TestDisk` desde su fuente oficial o desde los repositorios del sistema.
3. Verificar permisos administrativos o uso de `sudo`.
4. Preparar una unidad o carpeta distinta para almacenar los archivos recuperados.
5. Evitar escribir sobre el disco o particion afectada.

## 2. Verificacion de la herramienta

Antes de iniciar la practica, confirme que `TestDisk` se encuentra disponible:

```bash
testdisk
```

O use el script incluido en este proyecto:

```bash
bash scripts/verificar-testdisk.sh
```

## 3. Iniciar TestDisk

### En Windows

1. Abra la carpeta donde instalo `TestDisk`.
2. Ejecute `testdisk_win.exe`.

### En Linux o macOS

1. Abra una terminal.
2. Navegue hasta la carpeta de `TestDisk` o use la instalacion del sistema.
3. Ejecute:

```bash
sudo testdisk
```

4. Seleccione `[Create]` para crear un archivo de registro.

## 4. Seleccionar el disco

1. Use las flechas del teclado para elegir el disco a analizar.
2. Presione `Enter`.
3. Seleccione el tipo de tabla de particion detectado por la herramienta.
4. Lo usual es:

- `Intel` para MBR;
- `EFI GPT` para GPT.

## 5. Analizar y buscar particiones

1. Seleccione `[Analyze]`.
2. Presione `Enter`.
3. Elija `[Quick Search]`.
4. Espere el resultado del analisis.

Si no aparecen todas las particiones esperadas:

1. Seleccione `[Deeper Search]`.
2. Espere una busqueda mas exhaustiva.

## 6. Recuperar particiones

1. Revise las particiones encontradas.
2. Si una particion aparece como `D` de deleted, cambiela segun corresponda:

- `P` para primary;
- `L` para logical;
- `E` para extended.

3. Verifique cuidadosamente que la seleccion sea correcta.
4. Elija `[Write]` para escribir la tabla de particiones.
5. Confirme con `Y`.

## 7. Recuperar archivos

Si la particion se reconoce pero faltan archivos:

1. Vuelva a abrir `TestDisk`.
2. Seleccione el disco y la particion correspondiente.
3. Entre en `[Advanced]`.
4. Use `[List]` para ver archivos y carpetas.
5. Seleccione el contenido a recuperar.
6. Presione `C` para copiar.
7. Guarde los archivos en otra ubicacion segura.

## 8. Verificacion final

1. Reinicie el sistema si es necesario.
2. Compruebe si la particion fue reconocida.
3. Abra la ubicacion donde copio los archivos.
4. Revise integridad, apertura y consistencia de los datos.

## 9. Buenas practicas

- No trabajar sobre el disco afectado salvo cuando sea estrictamente necesario.
- Registrar cada paso con capturas de pantalla.
- Validar dos veces antes de usar `[Write]`.
- Usar una unidad externa o un segundo disco para almacenar archivos recuperados.
- Priorizar la copia de informacion critica antes de cambios adicionales.
