import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    'm1g9f60d': {
      'es': 'Page Title',
      'en': '',
    },
    'eemjw0g1': {
      'es': 'Home',
      'en': '',
    },
  },
  // OnBoarding
  {
    'gmslnkkc': {
      'es': 'Conocé nuevas personas',
      'en': '',
    },
    '6k6f6pq9': {
      'es':
          'Hacé a nuevas amistades o traé a tus amigos para jugar y conocer nuevas personas juntos',
      'en': '',
    },
    'f6b1dyi6': {
      'es': 'Descubrí nuevos juegos',
      'en': '',
    },
    'h9omwthg': {
      'es':
          'Podés aprender sobre juegos que jamás jugaste o de personas que nunca conociste',
      'en': '',
    },
    'lgbzmvpx': {
      'es': 'Probá unos super snacks',
      'en': '',
    },
    'd83wpr6r': {
      'es':
          'Vas a poder comer y jugar al mismo tiempo. (Tratá de no ensuciar nomás)',
      'en': '',
    },
    'qut70rn5': {
      'es': 'Siguiente',
      'en': '',
    },
    'elpwbg8z': {
      'es': 'Saltar',
      'en': '',
    },
    '91ie432l': {
      'es': 'Home',
      'en': '',
    },
  },
  // AuthLogin
  {
    'gw7q42m5': {
      'es': 'brand.ai',
      'en': '',
    },
    'hlpdhxgh': {
      'es': 'Iniciar Sesion',
      'en': '',
    },
    'jz874qk0': {
      'es': 'Bienvenido de Vuelta',
      'en': '',
    },
    'vrhj4pl0': {
      'es':
          'Rellena tu informacion de inicio de sesion para poder acceder a tu cuenta.',
      'en': '',
    },
    'te63bcs5': {
      'es': 'Email',
      'en': '',
    },
    'guqs5bl4': {
      'es': 'Contraseña',
      'en': '',
    },
    'uhtvuz62': {
      'es': 'Iniciar Sesion',
      'en': '',
    },
    'w7u60rot': {
      'es': 'O Inicia Sesion con',
      'en': '',
    },
    'i15bf7g9': {
      'es': 'Continuar con Google',
      'en': '',
    },
    '2w0f188a': {
      'es': 'Olvidaste tu Contraseña?',
      'en': '',
    },
    'tjduu34m': {
      'es': 'Home',
      'en': '',
    },
  },
  // Miscellaneous
  {
    'hrh6z0c6': {
      'es': 'Error:[error]',
      'en': '',
    },
    'cg540m71': {
      'es': 'Email para cambiar tu contraseña, enviado!',
      'en': '',
    },
    '22iye1o3': {
      'es': 'El email es obligatorio!',
      'en': '',
    },
    'cfing3xc': {
      'es': 'Numero de telefono obligatorio y que empieze con +',
      'en': '',
    },
    '8v9v2hie': {
      'es': 'Las contraseñas no coinciden',
      'en': '',
    },
    'gpm16173': {
      'es': 'Mete el codigo de verificacion SMS',
      'en': '',
    },
    'i3vf7vl9': {
      'es':
          'Hace mucho tiempo que no te veia viajer, inicia sesion otra vez antes de que tengamos que borrar tu cuenta.',
      'en': '',
    },
    'ylzb9o5f': {
      'es':
          'Hace mucho tiempo que no te veia viajer, inicia sesion otra vez antes de que cambiemos el email de tu cuenta.',
      'en': '',
    },
    'kw2tzpr4': {
      'es': 'Email para cambio de Email (Jaja) enviado!',
      'en': '',
    },
    'i5uhzvsm': {
      'es': 'Este correo ya está en uso',
      'en': '',
    },
    'qbiikgcr': {
      'es': 'Las credenciales que pasaste están mal, vencidangas o corruptas',
      'en': '',
    },
    '9up7a401': {
      'es': '',
      'en': '',
    },
    '5u82dq84': {
      'es': '',
      'en': '',
    },
    '6imyz6w1': {
      'es': '',
      'en': '',
    },
    'r2dp2afs': {
      'es': '',
      'en': '',
    },
    'vreqq9ub': {
      'es': '',
      'en': '',
    },
    'zvw8f8ei': {
      'es': '',
      'en': '',
    },
    'hgppbtgn': {
      'es': '',
      'en': '',
    },
    '4n5z67qu': {
      'es': '',
      'en': '',
    },
    'ik4fwwlv': {
      'es': '',
      'en': '',
    },
    '2rtlx0lj': {
      'es': '',
      'en': '',
    },
    '6qoa20cg': {
      'es': '',
      'en': '',
    },
    'jdwn4ouh': {
      'es': '',
      'en': '',
    },
    'k2mnr9k2': {
      'es': '',
      'en': '',
    },
    'qqs4vczf': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
