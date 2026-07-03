# Justo a Justo

App de lista de gastos compartidos entre un grupo de 4 personas. Permite registrar gastos, ver quién pagó qué, y calcular automáticamente cuánto debe pagar o recibir cada persona respecto al promedio del grupo.

## Tabla de contenidos

- [Requisitos previos](#requisitos-previos)
- [Instalación](#instalación)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Cómo ejecutar la app](#cómo-ejecutar-la-app)
- [Cómo generar el APK](#cómo-generar-el-apk)
- [Funcionalidades](#funcionalidades)
- [Criterio de cálculo del balance](#criterio-de-cálculo-del-balance)
- [Decisiones de diseño y arquitectura](#decisiones-de-diseño-y-arquitectura)
- [Solución de problemas comunes](#solución-de-problemas-comunes)
- [Reflexión técnica](#reflexión-técnica)

---

## Requisitos previos

Antes de correr el proyecto necesitas tener instalado:

| Herramienta | Versión mínima | Verificar con |
|---|---|---|
| Flutter SDK | 3.x | `flutter --version` |
| Dart SDK | Incluido con Flutter | `dart --version` |
| Android Studio | Cualquier versión reciente | — |
| Plugin de Flutter/Dart en Android Studio | — | `Settings > Plugins` |
| Un emulador Android configurado o un dispositivo físico con depuración USB activada | — | `flutter devices` |

Para confirmar que todo está bien instalado, corre en la terminal:

```bash
flutter doctor
```

Si aparece algún ❌, sigue las instrucciones que el mismo comando te da (normalmente son licencias de Android por aceptar o rutas de SDK faltantes).

---

## Instalación

1. Clona o descarga este repositorio.
2. Abre una terminal dentro de la carpeta del proyecto (donde está `pubspec.yaml`).
3. Instala las dependencias:

```bash
flutter pub get
```

4. Verifica que no haya errores de compilación:

```bash
flutter analyze
```

---

## Estructura del proyecto

```
lib/
├── main.dart                        # Punto de entrada, configura tema y router
├── models/
│   └── expense.dart                 # Modelo de datos de un gasto
├── providers/
│   └── expenses_provider.dart       # Estado global (Riverpod) y cálculo de balances
├── router/
│   └── app_router.dart              # Configuración de navegación (go_router)
├── screens/
│   ├── expenses_list_screen.dart    # Pantalla principal: lista + balances
│   └── add_expense_screen.dart      # Formulario para agregar un gasto
├── widgets/
│   ├── balance_card.dart            # Tarjeta de balance por persona
│   ├── expense_tile.dart            # Item individual de la lista de gastos
│   └── empty_state.dart             # Mensaje cuando no hay gastos
└── utils/
    ├── app_colors.dart              # Paleta de colores de la app
    └── formatters.dart              # Formateo de montos a 2 decimales
```

---

## Cómo ejecutar la app

### Opción A: Desde Android Studio

1. Abre el proyecto: `File > Open` y selecciona la carpeta raíz.
2. Espera a que Android Studio indexe el proyecto y descargue dependencias (barra de progreso abajo).
3. Selecciona un dispositivo/emulador en el dropdown de la barra superior.
4. Presiona el botón ▶️ (Run) o `Shift + F10`.

### Opción B: Desde terminal

1. Verifica que haya un dispositivo o emulador activo:

```bash
flutter devices
```

2. Corre la app:

```bash
flutter run
```

3. Con la app corriendo, puedes usar hot reload presionando `r` en la terminal (o el ícono de rayo ⚡ en Android Studio) para ver cambios de código sin reiniciar la app completa.

---

## Cómo generar el APK

Para tener un instalable que puedas compartir o guardar en Drive:

```bash
flutter build apk --release
```

El archivo resultante queda en:

```
build/app/outputs/flutter-apk/app-release.apk
```

### Variante más liviana (opcional)

Si quieres APKs separados por arquitectura de procesador (más pequeños):

```bash
flutter build apk --release --split-per-abi
```

Esto genera varios APKs (`armeabi-v7a`, `arm64-v8a`, `x86_64`) en la misma carpeta.

### Instalar el APK en un celular

1. Sube el archivo `.apk` a Google Drive (o transfiérelo por USB/cable).
2. Descárgalo en el celular Android.
3. Ábrelo desde el gestor de archivos del teléfono.
4. Si es la primera vez, Android pedirá activar "Permitir instalación de fuentes desconocidas" — actívalo solo para esa app/instalación.
5. Instala y abre la app normalmente.

---

## Funcionalidades

- **Lista de gastos**: muestra cada gasto con nombre, monto (2 decimales) y quién pagó, con un ícono de categoría según el nombre del gasto.
- **Formulario de nuevo gasto**: campos para nombre, monto y selector de quién pagó (lista fija de 4 personas).
- **Validaciones**:
  - Nombre no puede estar vacío.
  - Monto no puede estar vacío, ser texto no numérico, cero, ni negativo.
  - Debe seleccionarse quién pagó.
- **Cálculo de balance automático**: se recalcula y refleja en pantalla al instante al agregar un gasto nuevo, sin recargar manualmente.
- **Estado vacío**: mensaje amigable cuando todavía no hay gastos registrados.
- **Navegación**: entre lista y formulario usando `go_router`.

---

## Criterio de cálculo del balance

El balance de cada persona se calcula así:

```
balance = (monto total pagado por la persona) - (promedio del gasto total entre las 4 personas)
```

Donde el promedio es:

```
promedio = (suma de todos los gastos) / 4
```

**Interpretación visual:**
- Balance **positivo** (verde): la persona pagó más que el promedio, así que el grupo le debe dinero.
- Balance **negativo** (rojo): la persona pagó menos que el promedio, así que le debe al grupo.

Este cálculo vive en `providers/expenses_provider.dart`, en `balancesProvider`, y se recalcula automáticamente cada vez que `expensesProvider` cambia, gracias a `ref.watch` de Riverpod.

---

## Decisiones de diseño y arquitectura

- **Gestor de estado: Riverpod.** Para una app de este tamaño (una lista, un formulario, un cálculo derivado) Riverpod da justo lo necesario: providers reactivos sin el boilerplate de eventos/estados que exige Bloc. El balance se modela como un `Provider` derivado (`balancesProvider`) que observa la lista de gastos, así se actualiza solo sin lógica manual de refresco.
- **Formateo de decimales**: todos los montos pasan por `.toStringAsFixed(2)` para que la suma, el promedio y los valores individuales siempre se vean con exactamente 2 decimales, sin importar cuántos decimales genere la división internamente.
- **Estado vacío explícito**: en lugar de dejar una pantalla en blanco al abrir la app por primera vez, se muestra un ícono y un mensaje invitando a agregar el primer gasto.
- **Colores semánticos**: verde para balances positivos, rojo para negativos, siguiendo una convención universal de finanzas (ganar/deber) para que el usuario entienda el estado sin leer el número.

---

## Solución de problemas comunes

| Problema | Causa probable | Solución |
|---|---|---|
| `Target of URI doesn't exist` | El archivo importado no existe o el nombre no coincide exactamente (mayúsculas, guiones) | Verifica el nombre exacto del archivo en el explorador de proyecto |
| `StateNotifierProvider isn't defined` | Estás usando Riverpod 3.x con sintaxis de Riverpod 2.x | Usa `NotifierProvider` + `Notifier` (ver `expenses_provider.dart`) en vez de `StateNotifierProvider` |
| `The method 'push' isn't defined for BuildContext` | Falta el import de `go_router` en la pantalla | Agrega `import 'package:go_router/go_router.dart';` |
| `BOTTOM OVERFLOWED BY X PIXELS` | Un widget no tiene suficiente alto para su contenido | Ajusta `childAspectRatio` en el `GridView` o reduce el padding del widget afectado |
| Dependencias no reconocidas tras agregarlas al `pubspec.yaml` | No se corrió `pub get` | Corre `flutter clean` seguido de `flutter pub get` |

Si algo no compila, siempre corre en este orden:

```bash
flutter clean
flutter pub get
flutter run
```

---

## Reflexión técnica

*(Espacio para completar el párrafo de 5-7 líneas que pide el ejercicio, explicando en tus propias palabras por qué elegiste Riverpod y qué decisiones tomaste para el cálculo del balance.)*
