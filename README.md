# Yoka POS - Mobile Billing Application

Aplicación móvil profesional de punto de venta (POS) y facturación desarrollada con Flutter. Sistema completo para gestión de inventario, escaneo de códigos de barras e impresión térmica Bluetooth.

## Descripción

Yoka POS es un sistema de punto de venta offline-first diseñado para pequeños y medianos comercios. Optimiza el proceso de checkout, gestión de catálogo y generación de recibos de forma segura y completamente local en el dispositivo.

## Características Principales

- **Gestión de Productos**: Operaciones CRUD completas para inventario con soporte de códigos de barras y QR.
- **Sistema de Checkout Inteligente**: Construcción rápida de carrito mediante escaneo con cámara o entrada manual, con cálculo automático de totales.
- **Impresión Térmica Bluetooth**: Integración directa con impresoras térmicas para generación instantánea de recibos físicos.
- **Configuración de Tienda**: Gestión centralizada de detalles del negocio que se imprimen dinámicamente en los recibos.
- **Arquitectura Offline-First**: Base de datos local NoSQL con Hive. No requiere conexión a internet para funcionar.

## Tecnologías y Arquitectura

Desarrollado con principios de Clean Architecture y Feature-Driven Design para escalabilidad, separación de responsabilidades y testabilidad.

- **Framework**: Flutter (SDK >=3.1.0)
- **State Management**: flutter_bloc
- **Dependency Injection**: get_it
- **Routing**: go_router
- **Base de Datos Local**: hive, hive_flutter
- **Modelado de Datos**: json_serializable, equatable
- **Programación Funcional**: fpdart
- **Integraciones Hardware**: mobile_scanner (códigos de barras), print_bluetooth_thermal

## Estructura del Proyecto

Organizado con Feature-First Clean Architecture utilizando conceptos domain-driven.

```
lib/
├── core/                       # Utilidades core y componentes compartidos
│   ├── data/                   # Fuentes de datos globales (Hive initialization)
│   ├── error/                  # Modelos Failure/Exception (fpdart compatible)
│   ├── theme/                  # Estética UI, tipografía, estilos
│   ├── usecase/                # Contratos base UseCase
│   ├── utils/                  # Helpers (PrinterHelper, formatters)
│   ├── widgets/                # Widgets UI globales reutilizables
│   └── service_locator.dart    # Configuración DI get_it
│
└── features/                   # Módulos de características independientes
    ├── billing/                # Operaciones POS: Carrito, Checkout, Facturas
    ├── product/                # Gestión inventario: Agregar, Listar, Escanear
    ├── settings/               # Configuración: Conexión impresoras, Ajustes
    └── shop/                   # Configuración detalles de tienda
```

Cada feature se subdivide internamente en capas Clean Architecture: `data`, `domain` y `presentation`.

## Casos de Uso

- **Facturación Rápida**: El cajero abre la app, navega al checkout y usa la cámara para escanear códigos de barras de productos instantáneamente. Los productos se agregan al carrito, se calcula el total con impuestos y se finaliza el recibo.
- **Generación de Recibos Físicos**: Después de confirmar el checkout, la app activa una impresora térmica Bluetooth conectada para imprimir inmediatamente un recibo detallado con el encabezado del negocio.
- **Gestión de Inventario**: El administrador abre el módulo Productos para agregar nuevo stock a la base de datos local, capturando el código de barras para vincular el SKU para futuras ventas rápidas.
- **Operación Sin Conexión**: El negocio opera en un puesto con red inestable. La app funciona completamente mediante su base de datos local Hive y Bluetooth, sin verse afectada por caídas de red.

## Instalación

### Requisitos Previos
- Flutter SDK ^3.1.0 o superior
- Android Studio / Xcode para emuladores y builds
- Dispositivo físico Android/iOS y/o impresora térmica Bluetooth (opcional, para testing de hardware)

### Pasos

1. Clonar repositorio:
   ```bash
   git clone <repository_url>
   cd billing_app
   ```

2. Instalar dependencias:
   ```bash
   flutter pub get
   ```

3. Generar código (requerido para adaptadores Hive y serialización JSON):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. Ejecutar proyecto:
   ```bash
   flutter run
   ```

## Directrices de Contribución

1. **Clean Architecture**: Mantener límites estrictos entre capas `domain`, `data` y `presentation`.
2. **Estados Inmutables**: Emitir solo estados inmutables desde BLoCs utilizando `equatable`.
3. **Manejo de Errores**: Utilizar el patrón `Either<Failure, Type>` de fpdart para control flow de excepciones, sin excepciones directas en Domain.

## Autor

Desarrollado por **Jhonatan C.**

## Licencia

© 2026 Yoka POS. Todos los derechos reservados.
