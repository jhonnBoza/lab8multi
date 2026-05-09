# Lab 8 - Flutter App

Aplicación Flutter de ejemplo con **`Navigator` (rutas con nombre)**, **`ListView`** y formularios, basada en el mockup del laboratorio.

## Flujo de la app

```
LOGIN  ──►  MENU  ──┬──►  ITEMS (ListView)
                    ├──►  PROFILE
                    ├──►  SETTINGS
                    ├──►  PRODUCT REGISTRATION (FAB)
                    └──►  LOGOUT  ──►  LOGIN
```

## Características

- **Navegación con `Navigator`** usando rutas con nombre (labels) definidas en `AppRoutes`.
- **`ListView.builder` / `ListView.separated`** en MENU e Items.
- Pantalla de **Login** con validación de formulario (email y password).
- **MENU** con 4 opciones (Home, Profile, Settings, Logout) + FAB para registrar producto.
- Pantalla **Items** con un `ListView` de 10 elementos.
- Formulario de **Registro de productos** (nombre, descripción, precio) con validación.
- Tema Material 3 claro/oscuro automático.

## Estructura del proyecto

```
lib/
├── main.dart                              # MaterialApp + rutas con nombre
├── app/
│   ├── app_routes.dart                    # Constantes de rutas (labels)
│   └── app_theme.dart                     # Tema Material 3
└── screens/
    ├── login_screen.dart                  # LOGIN con email/password
    ├── menu_screen.dart                   # MENU principal
    ├── items_list_screen.dart             # ListView de items
    ├── product_registration_screen.dart   # Formulario de productos
    ├── profile_screen.dart                # Perfil
    └── settings_screen.dart               # Configuración
```

## Rutas (labels) definidas

| Label                          | Pantalla                      |
|--------------------------------|-------------------------------|
| `/`                            | `LoginScreen`                 |
| `/menu`                        | `MenuScreen`                  |
| `/items`                       | `ItemsListScreen`             |
| `/product-registration`        | `ProductRegistrationScreen`   |
| `/profile`                     | `ProfileScreen`               |
| `/settings`                    | `SettingsScreen`              |

Ejemplos de uso:

```dart
Navigator.pushNamed(context, AppRoutes.items);
Navigator.pushReplacementNamed(context, AppRoutes.menu);
Navigator.pushNamedAndRemoveUntil(
  context,
  AppRoutes.login,
  (route) => false,
);
```

## Cómo ejecutar

```bash
flutter pub get
flutter run                # dispositivo conectado
flutter run -d chrome      # web
flutter run -d windows     # windows
```

## Tests

```bash
flutter test
```

Pruebas incluidas (3/3 ✓):

1. La app inicia en `LoginScreen`.
2. Login válido navega al `MenuScreen`.
3. Desde el menú se accede al `ListView` de items.

## Plataformas soportadas

Android · iOS · Web · Windows
