# Phone Clone

Clon de la aplicacion nativa de telefono de Android, desarrollado con Flutter y Material Design 3.

## Requisitos

- Flutter SDK 3.10.7 o superior
- Dart SDK compatible

## Instalacion y ejecucion

```bash
flutter pub get
flutter run
```

## Estructura del proyecto

```
lib/
├── main.dart                    # Punto de entrada de la app
├── data/
│   └── fake_data.dart           # Modelos de datos y datos de prueba
├── screens/
│   ├── home_screen.dart         # Pantalla principal con navegacion
│   ├── favorites_screen.dart    # Pantalla de favoritos
│   ├── recents_screen.dart      # Pantalla de llamadas recientes
│   └── contacts_screen.dart     # Pantalla de contactos
└── widgets/
    ├── contact_tile.dart        # Widget reutilizable de contacto
    ├── dial_pad.dart            # Teclado de marcacion
    └── dial_button.dart         # Boton individual del teclado
```

## Descripcion general

La app replica las funciones basicas de la app de telefono:

- **Favoritos:** Lista de contactos marcados como favoritos
- **Recientes:** Historial de llamadas con tipo (entrante, saliente, perdida) y tiempo relativo
- **Contactos:** Lista completa de contactos ordenada alfabeticamente
- **Teclado de marcacion:** Teclado numerico para marcar numeros

La navegacion entre pantallas se realiza con un `NavigationBar` en la parte inferior. El teclado de marcacion se abre desde un boton flotante (FAB).

---

## Modelos de datos

Se encuentran en `lib/data/fake_data.dart`.

### Contact

| Propiedad     | Tipo     | Descripcion                          |
|---------------|----------|--------------------------------------|
| `name`        | `String` | Nombre del contacto                  |
| `number`      | `String` | Numero de telefono                   |
| `avatarColor` | `Color`  | Color del avatar circular            |
| `isFavorite`  | `bool`   | Indica si es favorito (default: false)|
| `initials`    | `String` | Propiedad calculada con las iniciales|

### CallRecord

| Propiedad  | Tipo       | Descripcion                          |
|------------|------------|--------------------------------------|
| `contact`  | `Contact`  | Contacto asociado a la llamada       |
| `type`     | `CallType` | Tipo de llamada                      |
| `date`     | `DateTime` | Fecha y hora de la llamada           |
| `duration` | `String`   | Duracion (vacio si fue perdida)      |

### CallType (enum)

| Valor      | Descripcion       | Color    | Icono             |
|------------|-------------------|----------|--------------------|
| `incoming` | Llamada entrante  | Azul     | `call_received`    |
| `outgoing` | Llamada saliente  | Verde    | `call_made`        |
| `missed`   | Llamada perdida   | Rojo     | `call_missed`      |

---

## Widgets y pantallas

### PhoneApp (`main.dart`)

Widget raiz de la aplicacion. Configura:

- **MaterialApp** con Material Design 3
- **Tema** basado en el color `#4285F4` (azul Google)
- **AppBar** sin elevacion
- **NavigationBar** con altura de 65px

### HomeScreen (`screens/home_screen.dart`)

**Tipo:** `StatefulWidget`

Pantalla principal que contiene la navegacion y la estructura general.

| Elemento             | Descripcion                                              |
|----------------------|----------------------------------------------------------|
| `AppBar`             | Muestra el titulo de la pestaña actual, iconos de busqueda y menu |
| `NavigationBar`      | 3 destinos: Favoritos, Recientes, Contactos              |
| `FloatingActionButton`| Boton verde que abre el teclado de marcacion             |

El estado `_currentIndex` controla que pantalla se muestra. El teclado se abre como un `ModalBottomSheet` que ocupa el 75% de la pantalla.

### FavoritesScreen (`screens/favorites_screen.dart`)

**Tipo:** `StatelessWidget`

Muestra los contactos que tienen `isFavorite: true` usando un `ListView.builder`. Cada elemento muestra:

- Avatar circular con las iniciales
- Nombre y numero del contacto
- Icono de estrella amarilla (`#FBBC05`)

### RecentsScreen (`screens/recents_screen.dart`)

**Tipo:** `StatelessWidget`

Muestra el historial de llamadas. Cada elemento incluye:

- Avatar del contacto
- Nombre (en rojo si la llamada fue perdida)
- Icono y color segun el tipo de llamada
- Tiempo relativo ("Hace 15 min", "Ayer", "Hace 3 dias")
- Duracion de la llamada (si aplica)
- Boton de llamada

### ContactsScreen (`screens/contacts_screen.dart`)

**Tipo:** `StatelessWidget`

Lista todos los contactos ordenados alfabeticamente. Incluye encabezados de seccion con la primera letra del nombre. Usa el widget `ContactTile` para cada contacto.

### ContactTile (`widgets/contact_tile.dart`)

**Tipo:** `StatelessWidget`

Widget reutilizable para mostrar un contacto en una lista.

| Propiedad   | Tipo            | Descripcion                        |
|-------------|-----------------|-------------------------------------|
| `contact`   | `Contact`       | Datos del contacto (requerido)      |
| `onTap`     | `VoidCallback?` | Accion al tocar el elemento         |
| `trailing`  | `Widget?`       | Widget al final (ej: boton de llamada)|

Internamente usa un `ListTile` con `CircleAvatar`.

### DialPad (`widgets/dial_pad.dart`)

**Tipo:** `StatefulWidget`

Teclado numerico completo que se presenta como bottom sheet.

| Componente       | Descripcion                                        |
|------------------|----------------------------------------------------|
| Drag handle      | Barra gris en la parte superior para cerrar         |
| Display          | Muestra el numero marcado con fuente grande (36px)  |
| Backspace        | Boton para borrar el ultimo digito                  |
| Grid 4x3         | Botones del 0-9, * y #                             |
| Boton de llamada | FAB verde que muestra "Llamando a [numero]..."      |

El estado `_dialedNumber` almacena el numero que el usuario va marcando.

### DialButton (`widgets/dial_button.dart`)

**Tipo:** `StatelessWidget`

Boton individual del teclado de marcacion.

| Propiedad | Tipo           | Descripcion                          |
|-----------|----------------|---------------------------------------|
| `number`  | `String`       | Digito principal (0-9, *, #)          |
| `letters` | `String`       | Letras secundarias (ABC, DEF, etc.)   |
| `onTap`   | `VoidCallback` | Accion al presionar                   |

Usa `InkWell` con borde circular de 40px para el efecto de toque.

---

## Capturas de pantalla

### Pantalla de Favoritos

<!-- Agrega tu captura aqui -->
<!-- ![Favoritos](ruta/a/captura_favoritos.png) -->

### Pantalla de Recientes

<!-- Agrega tu captura aqui -->
<!-- ![Recientes](ruta/a/captura_recientes.png) -->

### Pantalla de Contactos

<!-- Agrega tu captura aqui -->
<!-- ![Contactos](ruta/a/captura_contactos.png) -->

### Teclado de marcacion

<!-- Agrega tu captura aqui -->
<!-- ![Teclado](ruta/a/captura_teclado.png) -->

---

## Dependencias

| Paquete           | Version  | Uso                        |
|-------------------|----------|----------------------------|
| `flutter`         | SDK      | Framework principal        |
| `cupertino_icons`  | ^1.0.8   | Iconos estilo iOS          |
| `flutter_lints`    | ^6.0.0   | Reglas de linting (dev)    |

## Tecnologias

- **Flutter** con Dart
- **Material Design 3**
- Manejo de estado con `setState`
