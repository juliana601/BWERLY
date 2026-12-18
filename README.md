# Bwerly Mobile — avance integrado 0.1.1

Código de ambos integrantes según la guía maestra. Datos simulados, sin backend ni pagos reales. Las imágenes son ilustraciones provisionales del ZIP anterior. El tema utiliza tipografía del sistema para evitar descargas de fuentes. Los botones de navegación futura muestran avisos; likes, guardados y seguimiento son temporales.

## Integrar en el repositorio existente (Windows)
1. Descomprimir fuera del repositorio, por ejemplo C:\proyectos\Bwerly_integrado.
2. Abrir PowerShell en el repositorio BWERLY, verificar `git status` y guardar los cambios propios. Coordinar con Daniel antes de reemplazar archivos.
3. Ejecutar `powershell -ExecutionPolicy Bypass -File C:\proyectos\Bwerly_integrado\integrar.ps1 -Destino (Get-Location).Path`.
4. Ejecutar `flutter pub get`, `dart format lib test`, `flutter analyze`, `flutter test test/cart_provider_test.dart`, `flutter run -d chrome`.
5. Revisar `git diff`, publicar en una rama y abrir PR a main. No copiar .git ni forzar pushes.

## Proyecto independiente
Si no existe un proyecto Flutter, ejecutar `flutter create --project-name bwerly_mobile --platforms=android,ios,web .` en una carpeta nueva y aplicar el script de integración desde allí. Los archivos nativos se conservan del proyecto existente o se generan con Flutter; no vienen en este ZIP.

## Vistas independientes
- Daniel: `flutter run -d chrome -t lib/daniel_preview.dart`
- Juliana: `flutter run -d chrome -t lib/juliana_preview.dart`

## Verificación
Feed, like, guardar, seguir, abrir producto, talla obligatoria, agregar, contador, cantidades, eliminar, total, confirmación simulada. Verificar también en tamaño móvil. El SDK Flutter no está disponible en el entorno de empaquetado: compilación y pruebas pendientes de ejecución local.

## Próximas versiones
Explorar, perfiles, comentarios, publicación, checkout detallado, pedidos, autenticación, persistencia, video y backend quedan pendientes. No son parte del avance 0.1.
