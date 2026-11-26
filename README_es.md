# Pokédex

[English](README.md)

Una Pokédex hecha en Flutter para el celular y la web. Los datos vienen de PokéAPI.

## Cómo correr la app

Necesitás Flutter **3.47.9**. Si usás FVM, la versión ya está en `.fvmrc`. No hace falta configurar variables de entorno ni conseguir una clave de API. Sí precisás conexión para instalar las dependencias y cargar los datos por primera vez.

```bash
flutter pub get
flutter run -d chrome  # Para probarla en la web
flutter run            # Para móvil, elegí un dispositivo conectado o un emulador
```

Con FVM, corré primero `fvm install` y usá `fvm flutter` en los comandos de arriba.

## 1. Arquitectura y escalabilidad

Los widgets muestran la interfaz, los Cubits manejan la lógica y el estado, y el repositorio oculta los detalles de acceso a la API y a la caché. La app comparte estas capas entre la versión móvil y la web.

Por ahora, agregar casos de uso solo sumaría métodos que delegan en el repositorio. Tendrían más sentido si la lógica de negocio creciera.

Cada modelo de presentación guarda su DTO en un campo privado. Así evita copiar todos sus campos y expone solo los valores que necesita la pantalla. Los widgets no ven los DTO, pero los modelos de presentación siguen dependiendo de ellos. Por ahora la separación es parcial. Completarla queda como tarea para producción.

Elegí Hive porque esta caché solo necesita guardar y recuperar datos por clave. El proyecto no hace consultas relacionales ni cruces de tablas que justifiquen usar SQLite. Con una política de caché adecuada, Hive también puede servir en producción.

## 2. Qué prioricé en un día

- Concentré los tests en la lógica de la caché y en cómo cambia la interfaz al redimensionar la ventana. Faltan pruebas de navegación en la versión web.
- Prioricé la funcionalidad de la app. Quedó para después pulir la transición de vertical a horizontal y agregar controles de reintento.
- Dejé los casos de uso para cuando haya lógica que los justifique. La separación entre los DTO y la interfaz todavía es parcial.
- La app consulta primero al servidor y guarda la respuesta. Todavía no hay una regla que determine cuándo considerar desactualizada una copia en caché.

## 3. Manejo de estado y efectos secundarios

El flujo es **interfaz → Cubit → repositorio → API o caché**. Los Cubits emiten estados de carga, éxito o error, y los widgets se reconstruyen a partir de esos estados. El acceso a la red y al almacenamiento queda en el repositorio.

La lista y la ficha comparten la selección a través de `PokedexCubit`. Coordinar la lista y el detalle en dos diseños distintos complica un poco la navegación, pero permite cambiar el tamaño de la ventana y conservar tanto la selección como el estado de la ficha. En pantallas chicas, uno de los motivos para mantener la navegación por rutas fue conservar el gesto de deslizar para volver atrás en iOS.

## 4. Caché y uso sin conexión

Hive guarda cada página de la lista como JSON, con `limit` y `offset` como clave. Para las fichas usa el nombre del Pokémon. Si falla la consulta a la API, el repositorio usa la respuesta guardada. Si esa página o ficha no está en la caché, precisás conexión para cargarla.

Cuando el servidor responde bien, el repositorio sobrescribe la entrada de la caché sin comparar qué cambió. La caché todavía no tiene versión de formato ni plazo de vencimiento (TTL).

Si PokéAPI cambia el orden de la lista y la app combina páginas nuevas con otras guardadas, algún Pokémon puede aparecer dos veces o quedar afuera. Ese caso todavía necesita más pruebas.

## 5. Flutter Web

Con menos de 900 px de ancho, la ficha se abre en otra pantalla. A partir de 900 px, la lista queda a la izquierda y la ficha a la derecha. Así podés recorrer varios Pokémon sin perder la selección ni el lugar donde estabas en la lista. También consideré una grilla de tarjetas, pero preferí la vista dividida aunque llevara más trabajo coordinar la navegación.

Las flechas del carrusel dejan claro que hay más imágenes y te permiten recorrerlas con el mouse.

Todavía no hay enlaces directos a las fichas y las pruebas de navegación en la web siguen siendo limitadas. Al girar el dispositivo se nota un salto en la animación. En la vista dividida tampoco se resalta el Pokémon seleccionado.

## 6. Ejemplos de código limpio

- `PokemonRepository._getWithCache` hace la consulta, guarda la respuesta y recurre a la caché si falla el pedido a la API. La lista y las fichas comparten esa lógica.
- `PokemonItemModel` y `PokemonTypeModel` se encargan del formato y de los valores derivados que se muestran en pantalla. Así los widgets no tienen que calcularlos.
- `PokemonStats`, `PokemonTypePill` y `PokemonImage` muestran las estadísticas, la etiqueta de tipo y la imagen, respectivamente.
- `PokemonTheme` extiende `ThemeExtension` y reúne los colores y estilos de texto compartidos. Los widgets los toman de `context.pokemonTheme`, así que no hace falta repetir esos valores en cada uno.

## 7. Pruebas

Los tests del repositorio cubren la persistencia, el uso de la caché cuando falla la consulta a la API, la paginación y los fallos al guardar datos. Los tests de widgets comprueban que, al cambiar de diseño, se conserven la selección, el estado de la ficha y la posición de la lista. Le di prioridad a ese recorrido porque ahí ya habían aparecido problemas.

## 8. Flujo de trabajo con Git

Suelo integrar cada PR con *squash* para que quede un solo commit con un resumen claro de los cambios. Mi idea es hacer lo mismo antes de entregar el ejercicio.

## 9. Qué queda por hacer

1. Si falla la paginación, los Pokémon que ya cargaron siguen visibles. Al volver al final de la lista, la app reintenta el pedido. Queda agregar controles para volver a cargar la lista si falla el primer pedido, y para reintentar la carga de una ficha.
2. Agregar tests para los errores y reintentos de los Cubits, el uso sin conexión después de reiniciar la app y la navegación en Chrome.
3. Reflejar el Pokémon seleccionado en la URL, dar soporte a los botones Atrás y Adelante del navegador, suavizar los cambios de diseño y resaltar la selección en la vista dividida.
4. Evaluar un TTL para la caché y conservar los datos vencidos para cuando no haya conexión.
5. Completar la separación entre los DTO y la interfaz para que los widgets trabajen solo con modelos de presentación.
