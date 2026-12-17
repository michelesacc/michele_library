// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'lib_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class MicheleLibLocalizationsEs extends MicheleLibLocalizations {
  MicheleLibLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get app_name => 'Michele Library';

  @override
  String get home => 'Inicio';

  @override
  String get ok => 'Ok';

  @override
  String get force_login => 'Debes iniciar sesión para usar la aplicación';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get account_login => 'Inicia sesión en tu cuenta';

  @override
  String get enter_company_credentials => 'Ingrese las credenciales de su empresa para continuar';

  @override
  String get welcome => 'Bienvenido';

  @override
  String get settings => 'Configuración';

  @override
  String get privacy => 'Privacidad';

  @override
  String get read_privacy => 'Leer la declaración de privacidad';

  @override
  String get terms_and_conditions => 'Términos y condiciones';

  @override
  String get read_terms_and_conditions => 'Leer los términos y condiciones generales de uso';

  @override
  String get version => 'Versión';

  @override
  String get force_access =>
      'Usuario no autorizado.\n\nSe ha enviado una solicitud al equipo de soporte.\n\nPor favor, espere...';

  @override
  String get user_list => 'Lista de usuarios';

  @override
  String get enable_user => 'Habilitar usuario';

  @override
  String get admin => 'Admin';

  @override
  String get car_list => 'Lista de coches';

  @override
  String get no_user_car => 'No se encontró el vehículo.\n\nSolicite al equipo de soporte que añada su vehículo.';

  @override
  String get no_car => 'No se encontraron coches.\n\nUsa el botón \'+\' para añadir uno.';

  @override
  String get company_up => 'Empresa';

  @override
  String get company => 'empresa';

  @override
  String get add_company => 'Añadir empresa';

  @override
  String get enter_company_hint => 'Ingrese el nombre de la empresa';

  @override
  String add_a_new(String value) {
    return 'Añadir un nuevo $value';
  }

  @override
  String get save => 'Guardar';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get email_address => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get empty_password_error => 'Por favor, introduce tu contraseña';

  @override
  String get empty_email_error => 'Por favor, introduce un correo electrónico';

  @override
  String get invalid_email_error => 'Por favor, introduce un correo electrónico válido';

  @override
  String get password_email_error =>
      'Correo electrónico y/o contraseña incorrectos. Por favor, revisa la información que has introducido y vuelve a intentarlo.';

  @override
  String get warning => 'Advertencia';

  @override
  String get leave_app_description => '¿Seguro que quieres salir de la aplicación?';

  @override
  String get never_mind => 'Cancelar';

  @override
  String get leave => 'Salir';

  @override
  String get cancel => 'Cancelar';

  @override
  String get information => 'Información';

  @override
  String get mock_location => 'A simulated geolocation has been detected. It is not possible to proceed with saving.';

  @override
  String get location_denied => 'Se ha detectado una geolocalización simulada. No es posible guardar.';

  @override
  String get location_permanently_denied =>
      'Sono necessarie le autorizzazioni per accedere alla tua posizione. Apri le impostazioni dell\'app per attivarle.';

  @override
  String get operation_error => 'Se produjo un error al guardar. Por favor, inténtalo de nuevo.';

  @override
  String get clock_in_out => 'Entrada/Salida';

  @override
  String get clock_in_out_manage =>
      'Ahora puedes gestionar tus registros de entrada y salida directamente usando el botón de abajo';

  @override
  String get clock_in_out_presence => 'Registro de presencia';

  @override
  String get clock_in_out_record =>
      'Registra tus horas de entrada y salida durante la jornada laboral con el sistema de seguimiento de ubicación.';

  @override
  String get clock_in_your_record_ready => 'Listo para comenzar tu turno';

  @override
  String get clock_in_your_record_ready_description =>
      'Registre su hora de entrada al comenzar y su hora de salida al finalizar su jornada laboral.';

  @override
  String clock_in_out_timing(String value) {
    return 'Hoy ya has trabajado: $value horas.';
  }

  @override
  String clock_in_recorded_timing(String value) {
    return 'Entrada registrada a las: $value';
  }

  @override
  String get clock_in_your_record => 'Registra tu entrada.';

  @override
  String get clock_out_your_record_ready => 'Turno de trabajo en curso';

  @override
  String get clock_out_your_record => 'Registra tu salida.';

  @override
  String get clock_in_server => 'La entrada se guarda instantáneamente en el servidor.';

  @override
  String get clock_out_server => 'La salida se guarda instantáneamente en el servidor.';

  @override
  String get geolocation => 'Geolocalización';

  @override
  String get latitude_up => 'LATITUD';

  @override
  String get longitude_up => 'LONGITUD';

  @override
  String get precision => 'Precisión';

  @override
  String get detected_at => 'Detectada a las';

  @override
  String get shift_notes_optional => 'Notas sobre el turno (opcional)';

  @override
  String get clock_in_out_notes => 'Sede operativa, viajes, cualquier nota...';

  @override
  String get confirm_entry => 'Confirmar entrada';

  @override
  String get confirm_exit => 'Confirmar salida';

  @override
  String get update => 'Actualizar';

  @override
  String get update_geolocation =>
      'Para registrar tu entrada, primero debes actualizar tu geolocalización. Haz clic en el botón \'Actualizar\'.';

  @override
  String get clock_in_recorded => 'Registro de entrada realizado con éxito';

  @override
  String get clock_out_recorded => 'Registro de salida realizado con éxito';
}
