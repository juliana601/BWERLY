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

## Bwerly v0.2 — Daniel

Base: 4261fae (v0.1.0). Se conserva el carrito original y se amplían catálogo, búsqueda, filtros, perfil y estado social en memoria. Las imágenes nuevas son ilustraciones provisionales locales, no fotografías comerciales. No hay backend ni persistencia.

### Probar fuera del repositorio (PowerShell)

Descomprime el ZIP en una carpeta independiente y abre una terminal allí. Se incluyen las plataformas originales; si falta alguna, ejecuta `flutter create --platforms=web,android .` únicamente en la copia independiente.

```powershell
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run -d chrome
```

Se recomienda comparar la versión de Flutter con Juliana. El SDK de Daniel 3.50.3 reportó avisos de obsolescencia de material.dart en v0.1; no se migró la dependencia sin verificar compatibilidad. No se ejecutó Flutter en el entorno de generación; análisis, pruebas y compilación pendientes de validar localmente. Hay 18 casos de prueba escritos (4 originales + 14 nuevos).

### Integrar al repositorio existente

Detén Flutter. Revisa `git status` y conserva cualquier edición propia. Si solo hay cambios automáticos de Flutter, revisa `git diff` antes de restaurarlos. Actualiza la rama de Daniel con `git fetch origin` y `git merge origin/main` si corresponde. La rama existente `feature/daniel-feed` es válida; si el equipo acuerda el nuevo nombre, puedes crear `git switch -c feature/daniel-catalog` desde ella.

Desde la carpeta descomprimida, ejecuta:

```powershell
powershell -ExecutionPolicy Bypass -File .\integrar.ps1 -Destino C:\proyectos\BWERLY
```

El script exige Git limpio y rama de Daniel, crea respaldo ZIP del HEAD y copia archivos sin eliminar plataformas ni historial. Si falla durante la copia, revisa `git status` y el respaldo antes de repetir. Después, en el repositorio:

```powershell
cd C:\proyectos\BWERLY
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run -d chrome
```

Prueba las rutas, búsqueda combinada, tallas, carrito, comentarios, guardados, seguimiento y edición del perfil. Detén Flutter, revisa `git diff` y `git status`; no incluyas cambios de plataformas generados por el SDK sin coordinar. Publica únicamente después de validar:

```powershell
git add lib assets test pubspec.yaml pubspec.lock analysis_options.yaml README.md CHANGELOG.md integrar.ps1
git commit -m "Bwerly v0.2: catalogo e interacciones sociales"
git push -u origin HEAD
```

Abre un pull request hacia main para revisión conjunta.
