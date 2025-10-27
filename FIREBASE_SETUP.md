# Configuración de Firebase

Este proyecto usa Firebase para autenticación. Los archivos de configuración están excluidos del repositorio por seguridad.

## Archivos necesarios (no incluidos en git)

1. `lib/firebase_options.dart`
2. `android/app/google-services.json`
3. `ios/Runner/GoogleService-Info.plist`
4. `firebase.json`

## Cómo generar los archivos de configuración

### Opción 1: Usar FlutterFire CLI (Recomendado)

```bash
# Instalar FlutterFire CLI
dart pub global activate flutterfire_cli

# Configurar Firebase para el proyecto
flutterfire configure
```

### Opción 2: Descargar desde Firebase Console

1. Ve a https://console.firebase.google.com/
2. Selecciona el proyecto: **login-9ce23**
3. Descarga los archivos de configuración para cada plataforma:
   - Android: `google-services.json` → `android/app/`
   - iOS: `GoogleService-Info.plist` → `ios/Runner/`
   - Web: Ya configurado en `web/index.html`

## Habilitar Authentication

1. Ve a Firebase Console → Authentication
2. Habilita el método "Email/Password"
3. Guarda los cambios

## Ejecutar la aplicación

```bash
flutter pub get
flutter run -d chrome
```
