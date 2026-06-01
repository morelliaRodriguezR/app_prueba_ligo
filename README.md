# app_prueba_ligo

A new Flutter project.

## Movimientos de Cuenta - Módulo (Implementación inicial)

He comenzado la implementación del módulo **Movimientos de Cuenta** usando Clean Architecture y BLoC.

- Código implementado: estructura de carpetas `lib/features/movements`, BLoC, usecase `GetMovements`, repositorio simulado, datasource local con datos de ejemplo y pantallas `Login` / `Movements`.
- Dependencias añadidas en `pubspec.yaml`: `flutter_bloc`, `equatable`, `get_it`, `flutter_secure_storage`, `dio`, `intl`, `bloc_test`, `mocktail`.

Archivos clave:
- [lib/injection_container.dart](lib/injection_container.dart)
- [lib/main.dart](lib/main.dart)
- [lib/features/movements/presentation/pages/login_page.dart](lib/features/movements/presentation/pages/login_page.dart)
- [lib/features/movements/presentation/pages/movements_page.dart](lib/features/movements/presentation/pages/movements_page.dart)

Próximos pasos sugeridos:
- Añadir almacenamiento seguro de JWT y flujo de autenticación real.
- Implementar remote data source con `dio` para conectar API.
- Añadir tests adicionales y CI.

IA: Parte del código y la estructura inicial fue generado asistido por un modelo de IA para acelerar el scaffolding; todo código entregado deberá ser revisado y adaptado a reglas del proyecto.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
