// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'lib_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class MicheleLibLocalizationsIt extends MicheleLibLocalizations {
  MicheleLibLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get app_name => 'Michele Library';

  @override
  String get home => 'Home';

  @override
  String get ok => 'Ok';

  @override
  String get force_login => 'Devi effettuare l\'accesso per utilizzare l\'app';

  @override
  String get login => 'Accedi';

  @override
  String get logout => 'Esci';

  @override
  String get account_login => 'Accedi al tuo account';

  @override
  String get enter_company_credentials => 'Inserisci le credenziali aziendali per continuare';

  @override
  String get welcome => 'Benvenuto';

  @override
  String get settings => 'Impostazioni';

  @override
  String get privacy => 'Privacy';

  @override
  String get read_privacy => 'Leggi l\'informativa sulla privacy';

  @override
  String get terms_and_conditions => 'Termini e condizioni';

  @override
  String get read_terms_and_conditions => 'Leggi le condizioni generali di utilizzo';

  @override
  String get version => 'Versione';

  @override
  String get force_access =>
      'Utente non autorizzato.\n\nÈ stata inviata una richiesta al team di supporto.\n\nAttendere prego...';

  @override
  String get user_list => 'Elenco degli utenti';

  @override
  String get enable_user => 'Abilita utente';

  @override
  String get admin => 'Admin';

  @override
  String get car_list => 'Elenco delle auto';

  @override
  String get no_user_car => 'Nessuna auto trovata.\n\nChiedi all\'assistenza tecnica di aggiungere la tua auto.';

  @override
  String get no_car => 'Nessuna auto trovata.\n\nUsa il pulsante \'+\' per aggiungerne una.';

  @override
  String get company_up => 'Azienda';

  @override
  String get company => 'azienda';

  @override
  String get add_company => 'Aggiungi azienda';

  @override
  String get enter_company_hint => 'Inserisci il nome dell\'azienda';

  @override
  String add_a_new(String value) {
    return 'Aggiungi un nuovo $value';
  }

  @override
  String get save => 'Salva';

  @override
  String get edit => 'Modifica';

  @override
  String get delete => 'Elimina';

  @override
  String get email_address => 'Indirizzo e-mail';

  @override
  String get password => 'Password';

  @override
  String get empty_password_error => 'Inserisci la tua password';

  @override
  String get empty_email_error => 'Inserisci un indirizzo email';

  @override
  String get invalid_email_error => 'Inserisci un indirizzo email valido';

  @override
  String get password_email_error =>
      'Email e/o password non corrette. Si prega di ricontrollare le informazioni inserite e riprovare.';

  @override
  String get warning => 'Avviso';

  @override
  String get leave_app_description => 'Sei sicuro di voler uscire dall\'app?';

  @override
  String get never_mind => 'Annulla';

  @override
  String get leave => 'Esci';

  @override
  String get cancel => 'Annulla';

  @override
  String get information => 'Informazione';

  @override
  String get mock_location =>
      'E\' stata rilevata una geolocalizzazione simulata. Non e\' possibile procedere al salvataggio.';

  @override
  String get location_denied => 'Non possiamo accedere alla tua posizione se neghi il permesso.';

  @override
  String get location_permanently_denied =>
      'Se requieren permisos para acceder a tu ubicación. Abre la configuración de la aplicación para activarlos.';

  @override
  String get operation_error => 'Si è verificato un errore durante il salvataggio. Per favore, riprova.';

  @override
  String get clock_in_out => 'Timbratura';

  @override
  String get clock_in_out_manage =>
      'Ora puoi gestire le tue timbrature di entrata e uscita direttamente tramite il pulsante qui sotto';

  @override
  String get clock_in_out_presence => 'Timbratura presenze';

  @override
  String get clock_in_out_record =>
      'Registra l\'entrata e l\'uscita della giornata lavorativa con rilevazione posizione.';

  @override
  String get clock_in_your_record_ready => 'Pronto per iniziare il turno';

  @override
  String get clock_in_your_record_ready_description =>
      'Registra l\'entrata quando inizi e l\'uscita al termine del lavoro.';

  @override
  String clock_in_out_timing(String value) {
    return 'Oggi hai già lavorato: $value ore.';
  }

  @override
  String clock_in_recorded_timing(String value) {
    return 'Entrata registrata alle: $value';
  }

  @override
  String get clock_in_your_record => 'Registra la tua entrata.';

  @override
  String get clock_out_your_record_ready => 'Turno di lavoro in corso';

  @override
  String get clock_out_your_record => 'Registra la tua uscita.';

  @override
  String get clock_in_server => 'La timbratura viene salvata istantaneamente sul server.';

  @override
  String get clock_out_server => 'La timbratura viene salvata istantaneamente sul server.';

  @override
  String get geolocation => 'Geolocalizzazione';

  @override
  String get latitude_up => 'LATITUDINE';

  @override
  String get longitude_up => 'LONGITUDINE';

  @override
  String get precision => 'Precisione';

  @override
  String get detected_at => 'Rilevata alle';

  @override
  String get shift_notes_optional => 'Annotazioni turno (facoltative)';

  @override
  String get clock_in_out_notes => 'Sede operativa, trasferta, note eventuali...';

  @override
  String get confirm_entry => 'Conferma entrata';

  @override
  String get confirm_exit => 'Conferma uscita';

  @override
  String get update => 'Aggiorna';

  @override
  String get update_geolocation =>
      'Per registrare la tua entrata devi prima condividere aggiornare la tua geolocalizzazione. Clicca sul pulsante \'Update\'.';

  @override
  String get clock_in_recorded => 'Registrazione dell\'ingresso effettuata con successo';

  @override
  String get clock_out_recorded => 'Registrazione dell\'uscita effettuata con successo';
}
