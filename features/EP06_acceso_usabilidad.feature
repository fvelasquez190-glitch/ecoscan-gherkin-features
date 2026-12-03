# language: es
Característica: Acceso y usabilidad de la plataforma (EP06)
  Como usuario de EcoScan
  Quiero gestionar mi cuenta y navegar por un menú claro
  Para utilizar las funciones disponibles según mi tipo de plan

  # US27: Registrarse con correo y contraseña
  Esquema del escenario: Registro de nueva cuenta de usuario
    Dado que el usuario se encuentra en el formulario de registro
    Cuando ingresa el correo "<correo>" y la contraseña "<clave>"
    Entonces el sistema responde con "<resultado_registro>"

    Ejemplos:
      | correo               | clave        | resultado_registro                                         |
      | nuevo@upc.edu.pe     | EcoScan#2026 | Crea la cuenta exitosamente                                |
      | existente@upc.edu.pe | EcoScan#2026 | Informa que el correo ya está registrado                   |
      | nuevo@upc.edu.pe     | 123          | Indica qué requisitos de seguridad faltan en la contraseña |

  # US28: Iniciar sesión
  Esquema del escenario: Autenticación de usuario registrado
    Dado que existe una cuenta asociada a "<correo_registrado>"
    Cuando intenta iniciar sesión con "<correo_ingresado>" y "<clave_ingresada>"
    Entonces el sistema ejecuta "<resultado_login>"

    Ejemplos:
      | correo_registrado | correo_ingresado | clave_ingresada | resultado_login                               |
      | user@upc.edu.pe   | user@upc.edu.pe  | EcoScan#2026    | Concede acceso a la cuenta del usuario        |
      | user@upc.edu.pe   | user@upc.edu.pe  | ClaveErronea    | Muestra mensaje de error y bloquea el acceso  |

  # US29: Recuperar la contraseña
  Esquema del escenario: Solicitud de restablecimiento de contraseña
    Dado que el usuario selecciona la opción de recuperar contraseña
    Cuando ingresa el correo "<correo>"
    Entonces el sistema muestra "<resultado>"

    Ejemplos:
      | correo                | resultado                                                        |
      | registrado@upc.edu.pe | Envía un enlace al correo para crear una nueva contraseña        |
      | noexiste@upc.edu.pe   | Informa que no se encontró una cuenta con ese correo             |

  # US30: Navegar por el menú principal
  Esquema del escenario: Visualización del menú según tipo de cuenta
    Dado que el usuario abre la pantalla principal de EcoScan
    Cuando su cuenta tiene plan "<tipo_plan>"
    Entonces ve acceso directo a Escanear, Guía, Mapa y Perfil con "<estado_premium>"

    Ejemplos:
      | tipo_plan | estado_premium                                            |
      | gratuito  | Opciones Premium bloqueadas con invitación a suscribirse   |
      | premium   | Opciones Premium desbloqueadas y disponibles               |
