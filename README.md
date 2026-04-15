# releva-mobile

App móvil de Releva — captura de datos en campo, construida con Flutter.

## Stack

- **Framework:** Flutter (Dart)
- **Almacenamiento offline:** sqflite (SQLite local)
- **Estado:** Riverpod
- **HTTP:** Dio

## Funcionalidades principales

- Formulario guiado por ambiente (cuartos, baños, cocina, etc.)
- Modo offline obligatorio — guarda en SQLite local, sincroniza cuando hay señal
- Captura de fotos con GPS por ambiente como evidencia
- Validación de datos en campo antes de guardar
- Sincronización automática con el backend al recuperar conectividad

## Requisitos

- Flutter >= 3.x
- Android SDK

## Inicio rápido

```bash
flutter pub get
flutter run
```
