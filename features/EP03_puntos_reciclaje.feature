# language: es
Característica: Puntos de reciclaje cercanos (EP03)
  Como estudiante universitario o usuario
  Quiero ubicar puntos de reciclaje cercanos filtrados por material
  Para llevar mis residuos separados al lugar adecuado

  # US12: Ver el mapa de puntos de reciclaje cercanos
  Esquema del escenario: Carga del mapa según ubicación y conectividad
    Dado que el usuario abre la sección Mapa en EcoScan
    Cuando la ubicación está "<ubicacion>", la red está "<conexion>" y existen puntos "<existen_puntos>"
    Entonces el sistema muestra "<resultado_mapa>"

    Ejemplos:
      | ubicacion | conexion | existen_puntos | resultado_mapa                                          |
      | activa    | estable  | si             | Mapa con la posición del usuario y puntos cercanos      |
      | activa    | estable  | no             | Aviso de sin puntos en la zona y opción de ampliar radio |
      | activa    | sin_red  | no_aplica      | Mensaje indicando que se requiere conexión a internet   |

  # US13: Filtrar puntos por tipo de material
  Esquema del escenario: Filtrado de puntos de reciclaje por material
    Dado que el mapa muestra puntos de reciclaje
    Cuando el usuario selecciona el filtro "<material>"
    Entonces el sistema muestra "<resultado_filtro>"

    Ejemplos:
      | material | resultado_filtro                                              |
      | Vidrio   | Únicamente los puntos que reciben vidrio                      |
      | Pilas    | Mensaje indicando que no hay puntos cercanos para ese material |

  # US14: Ver el detalle de un punto de reciclaje
  Esquema del escenario: Consulta de ficha informativa de un punto
    Dado que el usuario selecciona un marcador en el mapa
    Cuando carga el detalle del punto con horario "<estado_horario>"
    Entonces visualiza la dirección, los materiales aceptados y "<dato_horario>"

    Ejemplos:
      | estado_horario | dato_horario                  |
      | registrado     | Horario de atención del punto |
      | no_registrado  | Texto "Horario no disponible" |

  # US15: Activar la ubicación para ver puntos cercanos
  Esquema del escenario: Solicitud de permiso de ubicación o búsqueda alternativa
    Dado que la ubicación del dispositivo está desactivada
    Cuando el usuario abre el mapa y selecciona "<opcion>"
    Entonces el sistema ejecuta "<accion_ubicacion>"

    Ejemplos:
      | opcion            | accion_ubicacion                                     |
      | Activar ubicación | Explica por qué la necesita y habilita la activación |
      | Ahora no          | Permite buscar puntos escribiendo una dirección      |
