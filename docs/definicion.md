# Definición del proyecto ExpressBites

La definición funcional oficial de ExpressBites es la especificación de V1 contenida en [`alcance.md`](alcance.md). Ese documento conserva íntegramente el problema, stakeholders, actores, objetivo, métricas, restricciones, alcance, conceptos, reglas, historias de usuario, casos de uso, flujo de pantallas y lineamientos visuales.

## Principio de esta versión

La versión 2 no cambia el producto definido por V1. Mantiene los mismos objetivos, alcance, requisitos, roles, funcionalidades, reglas de negocio, pantallas, navegación y resultados para el usuario. Solo utiliza una implementación interna diferente.

## Implementación interna

La versión 2 organiza el código en `domain`, `data`, `presentation` y `app`. Las pantallas invocan ViewModels; los ViewModels ejecutan casos de uso; los casos de uso dependen de contratos; y los adaptadores de datos implementan esos contratos usando Firebase, SQLite, preferencias locales, almacenamiento seguro y servicios HTTP.

Esta organización es una decisión de implementación. No autoriza a cambiar la experiencia ni a ampliar el alcance de V1.

## Regla de aceptación

Un usuario que complete el mismo flujo en V1 y V2 debe encontrar las mismas opciones, restricciones, mensajes, estados, navegación y resultado. La diferencia permitida debe permanecer dentro del código y de la persistencia, no ser perceptible en las funcionalidades del producto.
