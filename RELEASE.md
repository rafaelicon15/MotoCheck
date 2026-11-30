# MotoCheck — Release Android

## 1. Crear la llave de firma (una sola vez)

La llave de release identifica a la app para siempre en Google Play. **Si se pierde, no se puede actualizar la app.** Guárdala junto con sus contraseñas en un gestor de contraseñas y en un respaldo fuera de la PC.

```powershell
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -genkey -v `
  -keystore "$env:USERPROFILE\motocheck-upload.jks" `
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Crea `android/key.properties` (está en `.gitignore`, nunca se sube a GitHub):

```properties
storePassword=<tu contraseña del keystore>
keyPassword=<tu contraseña de la llave>
keyAlias=upload
storeFile=C:\\Users\\rafae\\motocheck-upload.jks
```

Sin `key.properties`, `flutter build --release` sigue funcionando pero firma con la llave debug (solo para pruebas).

## 2. Registrar la huella en Google Cloud (Google Sign-In)

```powershell
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -list -v `
  -keystore "$env:USERPROFILE\motocheck-upload.jks" -alias upload
```

En Google Cloud Console → APIs y servicios → Credenciales, crea un cliente OAuth **Android** con paquete `com.motocheck.motocheck` y el SHA-1 anterior. Para la prueba local, registra también la huella de depuración; al publicar en Play, agrega el SHA-1 de **Play App Signing** (Play Console → Configuración → Integridad de la app).

Obtén la huella usada por `flutter run` con:

```powershell
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -list -v `
  -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey `
  -storepass android
```

La pantalla de consentimiento OAuth necesita la URL del aviso de privacidad de la landing (`/privacidad`). La agenda con Google Calendar está apagada por defecto (`ENABLE_GOOGLE_CALENDAR`): ponla en `"true"` solo cuando Google apruebe la verificación OAuth del permiso `calendar.events`. Habilita también Google Calendar API en el proyecto. El permiso sensible `calendar.events` se solicita solo cuando el usuario activa la sincronización; completa la verificación de OAuth de Google antes de ofrecer esa función públicamente.

## 3. Compilar

`dart_defines.json` (en `.gitignore`) lleva el client ID **Web** de OAuth del proyecto Google Cloud `motocheck-500004`; sin él Google Sign-In no funciona en Android:

```json
{
  "GOOGLE_WEB_CLIENT_ID": "<id>.apps.googleusercontent.com",
  "ENABLE_GOOGLE_CALENDAR": "false"
}
```


Antes de cada entrega, sube `version` en `pubspec.yaml` (el número tras `+` debe crecer siempre).

```powershell
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter build appbundle --release --dart-define-from-file=dart_defines.json   # Google Play (.aab)
flutter build apk --release --split-per-abi --dart-define-from-file=dart_defines.json  # APK directo
```

Salidas:
- `build/app/outputs/bundle/release/app-release.aab`
- `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk` (el que sirve a casi todos los teléfonos actuales)

## 4. Google Play Console

1. Crear la app (cuenta de desarrollador: pago único de 25 USD).
2. Ficha de la tienda: usar la skill `aso` del proyecto para título, descripción corta/larga y capturas.
3. Aviso de privacidad: URL `/privacidad` de la landing.
4. Seguridad de los datos: la app no envía datos a servidores propios; el respaldo opcional usa Google Drive (`drive.appdata`) con el correo/nombre solo para mostrar la cuenta. La integración opcional de Calendar crea eventos de mantenimiento en el calendario principal.
5. Prueba cerrada (cuentas personales nuevas: 12 testers durante 14 días) → producción.

## 5. Distribución por la landing mientras llega Play

Seguir `landing/docs/DISTRIBUTION_RUNBOOK.md`: actualizar versión, fecha, tamaño y SHA-256 en `Home.tsx`, y `VITE_APK_URL` con la URL del APK alojado.

> Un APK firmado con la llave debug **no se puede actualizar** con uno firmado con la llave de release: quien tenga la versión de prueba debe desinstalarla (y respaldar en Drive antes si quiere conservar sus datos).

## 6. Capturas para la landing y Google Play

`lib/demo/main_demo.dart` arranca la app con datos de ejemplo (Bajaj NS200) y no forma parte del APK.

```powershell
flutter build web -t lib/demo/main_demo.dart
```

Sirve `build/web` (por ejemplo `python -m http.server --directory build/web`), abre la app a 390×844 y captura Inicio, Combustible y Refacciones. Las de la landing están en `motocheck-landing/client/public/assets/app/`. Para Google Play conviene capturarlas en un teléfono real (mínimo 1080 px de ancho).
