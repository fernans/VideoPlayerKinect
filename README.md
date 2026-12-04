# VideoPlayerKinect

VideoPlayerKinect is an Adobe AIR desktop experiment that plays a rotating list of local `.mov` videos when a person is detected by a Microsoft Kinect sensor. It is built with ActionScript 3, a Flash `.fla`/`.as` project and the `airkinect-2-core-mssdk.ane` native extension. Playback pauses while nobody is in front of the sensor and starts the next video when a spectator appears. ESC closes the application and R reloads the video list.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed.

**Author:** Fernans

## Requirements / How to run

- Windows (the bundled native extension targets Windows x86; the ANE also contains a macOS binary).
- Adobe AIR SDK 16.0 or a compatible Adobe Animate / Flash Professional version.
- Microsoft Kinect SDK compatible with `airkinect-2-core-mssdk.ane` (Microsoft Kinect for Windows SDK 1.x).
- A Kinect for Windows sensor (the application still starts without one, but no automatic playback is triggered).
- The source is `dev/VideoPlayerKinect.fla` and `dev/VideoPlayer.as`; the application descriptor is `dev/VideoPlayerKinect-app.xml`.
- Put `.mov` files in a `videos` folder next to the packaged application. The code reads `File.applicationDirectory/videos`; a copy is included in `dev/videos/`.
- To build, open `dev/VideoPlayerKinect.fla` in Adobe Animate/Flash, keep `VideoPlayer.as` as the document class, include the ANE, and publish/package with AIR 16.0. You can also use the ADT command line with the supplied descriptor and extension.

**Multimedia:** every media file is below 100 MB and is kept in the repository (mainly under `dev/videos/`). No external `VideoPlayerKinect-assets.zip` is required.

## Disclaimer

This software is provided "as is", without warranty of any kind, express or implied. No liability is accepted for errors, data loss or damages resulting from its use. Kinect, Adobe AIR, Adobe Animate and the third-party ANE are subject to their own licenses and terms.

**AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# VideoPlayerKinect

VideoPlayerKinect es un experimento de escritorio para Adobe AIR que reproduce una lista rotativa de vídeos `.mov` locales cuando un sensor Microsoft Kinect detecta a una persona. Está hecho con ActionScript 3, un proyecto Flash (`.fla`/`.as`) y la extensión nativa `airkinect-2-core-mssdk.ane`. La reproducción se detiene mientras no hay nadie frente al sensor y comienza el siguiente vídeo cuando aparece un espectador. ESC cierra la aplicación y R recarga la lista de vídeos.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes del proyecto estén editadas o eliminadas.

**Autor:** Fernans

## Requisitos / Cómo ejecutar

- Windows (la extensión nativa incluida está orientada a Windows x86; el ANE también contiene un binario para macOS).
- Adobe AIR SDK 16.0 o una versión compatible de Adobe Animate / Flash Professional.
- Microsoft Kinect SDK compatible con `airkinect-2-core-mssdk.ane` (Microsoft Kinect for Windows SDK 1.x).
- Un sensor Kinect para Windows (la aplicación arranca sin él, pero no se activa la reproducción automática).
- El código fuente está en `dev/VideoPlayerKinect.fla` y `dev/VideoPlayer.as`; el descriptor de la aplicación es `dev/VideoPlayerKinect-app.xml`.
- Coloca los archivos `.mov` en una carpeta `videos` junto a la aplicación empaquetada. El código lee `File.applicationDirectory/videos`; hay una copia incluida en `dev/videos/`.
- Para compilar, abre `dev/VideoPlayerKinect.fla` en Adobe Animate/Flash, mantén `VideoPlayer.as` como clase del documento, incluye el ANE y publica/empaqueta con AIR 16.0. También puedes usar ADT por línea de comandos con el descriptor y la extensión incluidos.

**Multimedia:** todos los archivos multimedia pesan menos de 100 MB y se conservan en el repositorio (principalmente en `dev/videos/`). No se necesita ningún `VideoPlayerKinect-assets.zip` externo.

## Aviso

Este software se proporciona "tal cual", sin ningún tipo de garantía, expresa o implícita. No se acepta responsabilidad por errores, pérdida de datos o daños derivados de su uso. Kinect, Adobe AIR, Adobe Animate y el ANE de terceros están sujetos a sus propias licencias y condiciones.

**Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).
