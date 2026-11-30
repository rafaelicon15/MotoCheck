# Documentación de MotoCheck

Documentación de usuario, producto, arquitectura y lanzamiento de la app.

| # | Documento | Archivo |
|---|---|---|
| 1 | Manual de usuario — cómo configurar la moto y usar cada sección | [MANUAL-USUARIO.md](MANUAL-USUARIO.md) |
| 2 | PRD — qué es, para quién, funciones, métricas, riesgos | [01-PRD.md](01-PRD.md) |
| 3 | Requisitos técnicos — stack, build, firma, despliegue | [ESTADO.md](../ESTADO.md#stack-técnico), [RELEASE.md](../RELEASE.md), [AUDITORIA.md](../AUDITORIA.md) |
| 4 | Flujo de la app — pantallas, navegación, qué hace cada botón | [03-FLUJO-APP.md](03-FLUJO-APP.md) |
| 5 | Diseño — colores, tarjetas, componentes | [ESTADO.md](../ESTADO.md#notas-de-diseño) y `lib/core/theme/app_theme.dart` |
| 6 | Esquema de datos — tablas, relaciones, auth, respaldo, migraciones | [05-ESQUEMA-DATOS.md](05-ESQUEMA-DATOS.md) |
| 7 | Plan de lanzamiento — fases, dependencias, responsables | [06-PLAN-LANZAMIENTO.md](06-PLAN-LANZAMIENTO.md) |

**Landing:** dirección visual en `motocheck-landing/ideas.md`, distribución en `motocheck-landing/docs/DISTRIBUTION_RUNBOOK.md` y SEO en `motocheck-landing/docs/SEO_GEO_STRATEGY_2026-08-18.md`.

**Regla:** si un cambio altera una función, un flujo o una tabla, actualiza el documento correspondiente en el mismo commit.
