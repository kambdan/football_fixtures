# Justificación de Decisiones Técnicas

## Por qué Clean Architecture + Vertical Slicing en lugar de la estructura sugerida?

### Estructura Sugerida en Requisitos
```
splash/
├── cubit/
├── utils/
├── view/
└── widget/
```

### Problemas de la Estructura Sugerida

1. **Mezcla de responsabilidades**
   - `view/` puede contener tanto lógica de UI como llamadas directas a servicios
   - No hay separación clara entre capa de datos y negocio

2. **Escalabilidad limitada**
   - Con 10+ features, todo estaría al mismo nivel
   - Difícil navegar entre features
   - Conflictos entre equipos trabajando en paralelo

3. **Testing complejo**
   - Sin separación de capas, difícil mockear dependencias
   - Tests unitarios mezclados con tests de UI

4. **Acoplamiento alto**
   - Features dependen entre sí
   - Cambiar una feature puede romper otras

### Ventajas de Clean Architecture + Vertical Slicing

```
features/
  fixtures/
    ├── data/       (Models, DataSources, Repository Impl)
    ├── domain/     (Entities, Repository Interface, UseCases)
    └── presentation/ (Cubit, Pages, Widgets)

  favorites/
    ├── data/
    ├── domain/
    └── presentation/
```

1. **Separación clara de responsabilidades**
   - Data: acceso a datos
   - Domain: lógica de negocio pura
   - Presentation: UI y estados

2. **Altamente escalable**
   - Cada feature es auto-contenida
   - Fácil agregar nuevas features sin tocar existentes

3. **Testing simple**
   - Cada capa se testea independientemente
   - Mocks fáciles con interfaces

4. **Bajo acoplamiento**
   - Features no se conocen entre sí
   - Core/ para código compartido

5. **Equipos paralelos**
   - Múltiples desarrolladores pueden trabajar sin conflictos
   - Cada uno en su feature

## 🎯 Comparación Práctica

### Escenario: Agregar nueva API de usuario

#### Con estructura sugerida:
```
❌ Modificar múltiples carpetas dispersas
❌ Riesgo de romper código existente
❌ Difícil saber qué archivos tocar
❌ Merge conflicts probables
```

#### Con Clean Architecture + Vertical Slicing:
```
✅ Crear features/user/
✅ Todo el código en un lugar
✅ Cero impacto en fixtures/favorites
✅ Sin merge conflicts
```