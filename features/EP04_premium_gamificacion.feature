# language: es
Característica: Seguimiento de hábitos y motivación Premium (EP04)
  Como usuario o suscriptor Premium
  Quiero gestionar mi suscripción, consultar mi historial y estadísticas, y participar en retos
  Para mantener hábitos constantes de reciclaje

  # US16: Ver el historial de residuos clasificados
  Esquema del escenario: Consulta de historial personal en plan Premium
    Dado que el usuario Premium ingresa a su historial de reciclaje
    Cuando el estado de registros es "<tiene_registros>"
    Entonces el sistema muestra "<vista_historial>"

    Ejemplos:
      | tiene_registros | vista_historial                                     |
      | si              | Lista con fecha, nombre del residuo y material      |
      | no              | Mensaje de historial vacío e invitación a escanear  |

  # US17: Filtrar el historial por fecha o material
  Esquema del escenario: Filtrado del historial por criterios
    Dado que el usuario Premium está visualizando su historial
    Cuando aplica un filtro por "<criterio>" con valor "<valor>"
    Entonces el sistema muestra "<resultado>"

    Ejemplos:
      | criterio | valor                 | resultado                                               |
      | fecha    | 01/11/2026-30/11/2026 | Registros correspondientes al rango de fechas elegido   |
      | material | Metal                 | Mensaje indicando que no hay registros para ese filtro  |

  # US18: Ver estadísticas personales de reciclaje
  Esquema del escenario: Visualización de estadísticas e impacto ambiental
    Dado que el usuario Premium abre el módulo de estadísticas
    Cuando su volumen de actividad es "<actividad>" y consulta "<vista>"
    Entonces el sistema muestra "<salida_estadistica>"

    Ejemplos:
      | actividad    | vista          | salida_estadistica                                           |
      | suficiente   | Resumen        | Indicadores por material y evolución mensual                 |
      | insuficiente | Resumen        | Aviso de que se necesitan más registros para mostrar métricas |
      | suficiente   | Estimación CO2 | Valor estimado junto con la explicación de cómo se calculó   |

  # US19: Participar en retos de reciclaje
  Esquema del escenario: Gestión de participación en retos
    Dado que el usuario Premium accede a la sección de retos
    Cuando realiza la acción "<accion>" sobre un reto en estado "<estado_reto>"
    Entonces el sistema responde con "<resultado_reto>"

    Ejemplos:
      | accion      | estado_reto | resultado_reto                                       |
      | Inscribirse | activo      | Registra su participación y muestra el progreso      |
      | Inscribirse | finalizado  | Informa que el reto ya terminó                       |
      | Verificar   | completado  | Marca el reto como completado al cumplir la meta     |

  # US20: Acumular puntos por reciclar
  Esquema del escenario: Suma de puntos por acciones de reciclaje
    Dado que el usuario Premium cuenta con "<puntos_iniciales>" puntos
    Cuando completa la acción "<accion>" que otorga "<puntos_ganados>" puntos
    Entonces su saldo actualizado es "<puntos_finales>" puntos

    Ejemplos:
      | puntos_iniciales | accion                | puntos_ganados | puntos_finales |
      | 100              | Clasificar un residuo | 15             | 115            |
      | 115              | Completar reto activo | 50             | 165            |

  # US21: Canjear recompensas
  Esquema del escenario: Canje de puntos en el catálogo de recompensas
    Dado que el usuario Premium tiene "<saldo_actual>" puntos disponibles
    Cuando selecciona una recompensa con costo de "<costo_puntos>" puntos y confirma
    Entonces el sistema ejecuta "<resultado_canje>"

    Ejemplos:
      | saldo_actual | costo_puntos | resultado_canje                                           |
      | 200          | 150          | Descuenta 150 puntos, deja 50 y registra el canje         |
      | 80           | 150          | Informa que le faltan 70 puntos para realizar el canje    |

  # US22: Contratar la suscripción Premium
  Esquema del escenario: Contratación y cancelación del plan Premium
    Dado que el usuario tiene sesión iniciada en EcoScan
    Cuando realiza "<accion_plan>" con estado "<estado_pago>"
    Entonces el sistema aplica "<resultado_plan>"

    Ejemplos:
      | accion_plan          | estado_pago | resultado_plan                                           |
      | Contratar Premium    | aprobado    | Activa inmediatamente las funciones Premium              |
      | Contratar Premium    | rechazado   | Informa el error de pago y mantiene el plan gratuito     |
      | Cancelar suscripción | vigente     | Mantiene el acceso Premium hasta el fin del ciclo pagado |
