# Comandos utiles

## Verificar TestDisk

```bash
which testdisk
testdisk
```

## Instalar en Kali Linux

```bash
sudo apt update
sudo apt install testdisk
```

## Ejecutar con privilegios

```bash
sudo testdisk
```

## Crear una carpeta para evidencias

```bash
mkdir -p evidencias
```

## Guardar salida basica de verificacion

```bash
bash scripts/verificar-testdisk.sh | tee evidencias/verificacion-testdisk.txt
```
