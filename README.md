# Mezclador de audio

Controla el volumen de cada aplicación y elige la salida de audio desde la barra de menús de macOS.

## Instalación

Descarga [Mezclador-de-audio.zip](https://github.com/eduardomer0408/mi-mezclador/releases/download/v1.0/Mezclador-de-audio.zip), descomprímelo y mueve **Mezclador de audio** a Aplicaciones. Cierra cualquier otra copia del mezclador antes de abrirlo.

Esta descarga requiere un Mac con Apple Silicon y macOS 14.2 o posterior. La app tiene firma local y carece de notarización de Apple.

## Uso

1. Abre **Mezclador de audio** y haz clic en el altavoz de la barra de menús.
2. Reproduce sonido en una aplicación y mueve su deslizador. La primera vez, macOS puede pedirte acceso al audio del sistema.
3. Elige uno o varios dispositivos de salida.

El atajo predeterminado es **Control + Opción + V**. Si también usas [Mi Portapapeles](https://github.com/eduardomer0408/mi-portapapeles), cambia el atajo en el pie del mezclador para evitar conflictos.

## Compilación

En macOS, con las herramientas de línea de comandos de Xcode y Swift 6.3, ejecuta desde la raíz del repositorio

```sh
./compilar.sh
open "build/Mezclador de audio.app"
```

## Créditos

Edición creada por [eduardomer0408](https://github.com/eduardomer0408) a partir de [Audio Mixer 1.0.0 de Racks Labs](https://github.com/eljommys/mac-audio-mixer/tree/8f2cc9dd250798f4e57cd54d004ebe7d73a666ea). Incluye un icono de altavoz en la barra de menús, enlaces a ambos proyectos y preferencias independientes.
