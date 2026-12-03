# language: es
Característica: Identificación de residuos con la cámara (EP01)
  Como estudiante universitario o usuario de EcoScan
  Quiero identificar residuos mediante cámara o galería y recibir recomendaciones de disposición
  Para segregar correctamente sin depender de búsquedas externas

  # US01: Escanear un residuo con la cámara
  Esquema del escenario: Escaneo con cámara según el estado del permiso
    Dado que el usuario se encuentra en la pantalla de escaneo de EcoScan
    Y el permiso de cámara del dispositivo está en estado "<estado_permiso>"
    Cuando enfoca el residuo "<residuo>" y presiona el botón "Escanear"
    Entonces el sistema ejecuta "<resultado_esperado>"

    Ejemplos:
      | estado_permiso | residuo           | resultado_esperado                                       |
      | concedido      | Botella PET vacía | Analiza la imagen y muestra el resultado de identificación |
      | denegado       | Lata de aluminio  | Solicita activar el permiso de cámara del dispositivo      |

  # US02: Cargar una imagen desde la galería
  Esquema del escenario: Carga de imagen desde la galería del dispositivo
    Dado que el usuario abre el selector de galería en EcoScan
    Cuando selecciona el archivo "<archivo>" con formato "<tipo_archivo>"
    Entonces el sistema responde con "<accion_sistema>"

    Ejemplos:
      | archivo           | tipo_archivo    | accion_sistema                                              |
      | envase_vidrio.jpg | image/jpeg      | Analiza la imagen cargada y muestra el resultado            |
      | documento.pdf     | application/pdf | Informa que el formato no es válido y no procesa el archivo |

  # US03: Ver el material identificado
  Esquema del escenario: Visualización del material y desglose de componentes
    Dado que EcoScan completó el análisis de una imagen
    Cuando presenta la ficha de resultado para "<objeto>"
    Entonces muestra los materiales identificados "<materiales>"

    Ejemplos:
      | objeto                  | materiales                                        |
      | Botella de vidrio       | Vidrio                                            |
      | Vaso con tapa y sorbete | Plástico (tapa y sorbete), Cartón/Plástico (vaso) |

  # US04: Recibir aviso cuando el residuo no se reconoce
  Escenario: Residuo no reconocido y reintento de escaneo
    Dado que el usuario escaneó una imagen borrosa o un objeto no reconocido
    Cuando el sistema finaliza el análisis sin coincidencia válida
    Entonces muestra un aviso indicando que no pudo identificar el residuo
    Y sugiere mejorar la iluminación o cambiar el ángulo de captura
    Cuando el usuario presiona "Escanear de nuevo"
    Entonces el sistema vuelve a abrir la vista de cámara

  # US05: Ver el contenedor recomendado
  Esquema del escenario: Recomendación de contenedor según reciclabilidad
    Dado que el sistema identificó el residuo "<residuo>"
    Cuando muestra el resultado al usuario
    Entonces indica "<contenedor_recomendado>"

    Ejemplos:
      | residuo             | contenedor_recomendado                       |
      | Botella de plástico | Contenedor de Plásticos / Aprovechables      |
      | Tecnopor con grasa  | Residuo no aprovechable (contenedor general) |

  # US06: Ver la explicación del contenedor
  Escenario: Consulta del motivo de recomendación del contenedor
    Dado que el sistema muestra el contenedor recomendado para un residuo
    Cuando el usuario despliega la explicación
    Entonces visualiza un texto breve con el motivo de la recomendación

  # US07: Ver los pasos de preparación del residuo
  Esquema del escenario: Indicación de pasos previos al desecho
    Dado que el sistema identifica el residuo "<residuo>"
    Cuando muestra la pantalla de resultado
    Entonces "<comportamiento_preparacion>"

    Ejemplos:
      | residuo          | comportamiento_preparacion                                        |
      | Envase de yogurt | Muestra los pasos de vaciar, enjuagar/escurrir y retirar la tapa  |
      | Hoja de papel    | Omite la sección de preparación por no requerir acondicionamiento |
