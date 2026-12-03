# language: es
Característica: Calidad, seguridad y rendimiento de la plataforma (EP07)
  Como usuario de EcoScan
  Quiero que la aplicación sea rápida, segura, multiplataforma y disponible
  Para utilizarla con confianza en cualquier momento

  # US31: Rapidez del reconocimiento de residuos
  Esquema del escenario: Tiempo de respuesta del escáner según conexión
    Dado que el usuario envía una imagen de residuo para identificar
    Cuando la conexión a internet es "<estado_red>"
    Entonces el sistema cumple con "<comportamiento_rendimiento>"

    Ejemplos:
      | estado_red | comportamiento_rendimiento                                             |
      | estable    | Muestra el resultado de identificación en un máximo de 5 segundos      |
      | lenta      | Muestra indicador de progreso e informa que tardará más de lo habitual |

  # US32: Protección de datos personales
  Esquema del escenario: Seguridad de credenciales, datos y comunicaciones
    Dado que el sistema gestiona cuentas e historiales de reciclaje
    Cuando se ejecuta la operación "<operacion>"
    Entonces el sistema garantiza "<control_seguridad>"

    Ejemplos:
      | operacion                           | control_seguridad                                          |
      | Almacenar contraseña de cuenta      | Guarda la contraseña cifrada y nunca en texto plano         |
      | Intentar ver historial de otro user | Deniega el acceso no autorizado a la información            |
      | Enviar credenciales en login        | Realiza la transmisión mediante conexión cifrada (HTTPS)    |

  # US33: Compatibilidad con Android y web
  Esquema del escenario: Ejecución correcta en Android y navegadores web
    Dado que el usuario accede a EcoScan desde "<plataforma>"
    Cuando utiliza las funcionalidades correspondientes
    Entonces el sistema responde con "<resultado_compatibilidad>"

    Ejemplos:
      | plataforma                    | resultado_compatibilidad                             |
      | Celular Android 10 o superior | Ejecuta las funciones principales sin errores        |
      | Navegador web actualizado     | Ejecuta las funciones disponibles en la versión web  |

  # US34: Disponibilidad del servicio
  Esquema del escenario: Continuidad operativa y manejo de fallas
    Dado que se supervisa la operación del servicio EcoScan
    Cuando se evalúa el escenario "<escenario>"
    Entonces el sistema cumple con "<resultado_disponibilidad>"

    Ejemplos:
      | escenario        | resultado_disponibilidad                                         |
      | Medición mensual | Mantiene disponibilidad operativa de al menos 99 % del tiempo    |
      | Falla temporal   | Muestra un mensaje indicando la falla y sugiere intentarlo luego   |
```[cite: 17, 26]

¿Ya los subiste o quieres que pasemos a revisar el *Impact Map* o la sección *About-The-Team*?[cite: 17, 21, 26]
