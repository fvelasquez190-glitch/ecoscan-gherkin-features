# language: es
Característica: Información confiable sobre reciclaje (EP02)
  Como estudiante universitario
  Quiero consultar una guía organizada por categorías con fuentes y ejemplos
  Para resolver mis dudas sobre reciclaje de forma rápida y confiable

  # US08: Consultar la guía de reciclaje por categoría
  Esquema del escenario: Selección de categoría en la guía de reciclaje
    Dado que el usuario ingresa a la guía de reciclaje
    Cuando selecciona la categoría "<categoria>" en estado "<estado>"
    Entonces el sistema muestra "<respuesta>"

    Ejemplos:
      | categoria | estado    | respuesta                                                 |
      | Plásticos | disponible| Información detallada del material y contenedor asociado  |
      | Baterías  | sin_datos | Mensaje indicando que la información aún no está disponible |

  # US09: Buscar un material en la guía
  Esquema del escenario: Búsqueda por nombre de residuo en la guía
    Dado que el usuario se encuentra en el buscador de la guía
    Cuando escribe el término "<termino>"
    Entonces el sistema muestra "<resultado>"

    Ejemplos:
      | termino     | resultado                                                      |
      | botella     | Lista de resultados coincidentes con botellas y su disposición |
      | xyz123inval | Aviso de sin coincidencias y sugerencia de escanear el residuo |

  # US10: Ver la fuente de una recomendación
  Esquema del escenario: Consulta de fuente normativa o documental
    Dado que el usuario observa una recomendación en EcoScan
    Cuando presiona "Ver fuente" con el enlace en estado "<estado_enlace>"
    Entonces el sistema muestra "<detalle_fuente>"

    Ejemplos:
      | estado_enlace | detalle_fuente                                                  |
      | disponible    | Nombre de la normativa o documento y enlace de referencia       |
      | no_disponible | Nombre de la fuente y aviso de que el enlace no está disponible |

  # US11: Ver ejemplos de residuos por categoría
  Esquema del escenario: Visualización de ejemplos y excepciones por categoría
    Dado que el usuario abre una categoría dentro de la guía
    Cuando el sistema carga el contenido de "<categoria>"
    Entonces muestra "<contenido_mostrado>"

    Ejemplos:
      | categoria | contenido_mostrado                                                  |
      | Cartón    | Ejemplos ilustrados (cajas limpias) y excepciones (cartón con grasa) |
      | Vidrio    | Ejemplos ilustrados (botellas/frascos) y excepciones (espejos/rotos) |
