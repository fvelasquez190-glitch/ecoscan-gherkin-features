# language: es
Característica: Apoyo a instituciones de reciclaje (EP05)
  Como encargado de una institución de reciclaje
  Quiero verificar residuos dudosos, registrar clasificaciones, emitir reportes y compartir EcoScan
  Para optimizar la gestión operativa de residuos en mi organización

  # US23: Verificar residuos dudosos con el escáner
  Esquema del escenario: Verificación de residuos en modo institucional
    Dado que el encargado tiene sesión iniciada en su cuenta institucional
    Cuando escanea un residuo dudoso en condición "<condicion>"
    Entonces el sistema muestra "<respuesta>"

    Ejemplos:
      | condicion     | respuesta                                                 |
      | identificable | Muestra el material detectado y el contenedor recomendado |
      | ambiguo       | Indica que el residuo requiere revisión manual            |

  # US24: Registrar la clasificación verificada
  Esquema del escenario: Confirmación o descarte de verificación
    Dado que el encargado ha verificado un residuo con el escáner
    Cuando elige la acción "<accion>"
    Entonces el sistema realiza "<resultado>"

    Ejemplos:
      | accion              | resultado                                              |
      | Confirmar           | Guarda el registro con fecha y material identificado   |
      | Salir sin confirmar | Descarta el resultado sin almacenarlo en el historial  |

  # US25: Generar reportes de clasificación por período
  Esquema del escenario: Generación y exportación de reportes institucionales
    Dado que el encargado accede al módulo de reportes
    Cuando selecciona el rango "<rango>" con datos "<hay_datos>" y ejecuta "<accion>"
    Entonces el sistema responde con "<resultado_reporte>"

    Ejemplos:
      | rango                 | hay_datos | accion   | resultado_reporte                                      |
      | 01/10/2026-31/10/2026 | si        | Generar  | Muestra un resumen de residuos clasificados por material |
      | 01/01/2026-10/01/2026 | no        | Generar  | Informa que no existen datos en el período elegido      |
      | 01/10/2026-31/10/2026 | si        | Exportar | Descarga el reporte generado en un archivo              |

  # US26: Compartir EcoScan con el público
  Escenario: Generación de enlace público y acceso ciudadano
    Dado que el encargado tiene sesión iniciada en EcoScan
    Cuando presiona el botón "Compartir"
    Entonces el sistema genera un enlace de acceso directo a EcoScan
    Cuando una persona abre dicho enlace
    Entonces accede a las funciones gratuitas de EcoScan
