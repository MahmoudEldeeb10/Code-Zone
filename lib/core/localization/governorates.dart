import '../../l10n/app_localizations.dart';

/// Governorate keys. These are what we store in the user data.
/// The display names come from the ARB files, so they change with the language.
const List<String> governorateKeys = [
  'cairo',
  'giza',
  'alexandria',
  'qalyubia',
  'port_said',
  'suez',
  'dakahlia',
  'sharqia',
  'gharbia',
  'monufia',
  'beheira',
  'kafr_el_sheikh',
  'damietta',
  'ismailia',
  'fayoum',
  'beni_suef',
  'minya',
  'assiut',
  'sohag',
  'qena',
  'luxor',
  'aswan',
  'red_sea',
  'new_valley',
  'matrouh',
  'north_sinai',
  'south_sinai',
];

/// Usage: Text(context.l10n.governorateName(user.governorate))
extension GovernorateName on AppLocalizations {
  String governorateName(String key) {
    switch (key) {
      case 'cairo':
        return governorateCairo;
      case 'giza':
        return governorateGiza;
      case 'alexandria':
        return governorateAlexandria;
      case 'qalyubia':
        return governorateQalyubia;
      case 'port_said':
        return governoratePortSaid;
      case 'suez':
        return governorateSuez;
      case 'dakahlia':
        return governorateDakahlia;
      case 'sharqia':
        return governorateSharqia;
      case 'gharbia':
        return governorateGharbia;
      case 'monufia':
        return governorateMonufia;
      case 'beheira':
        return governorateBeheira;
      case 'kafr_el_sheikh':
        return governorateKafrElSheikh;
      case 'damietta':
        return governorateDamietta;
      case 'ismailia':
        return governorateIsmailia;
      case 'fayoum':
        return governorateFayoum;
      case 'beni_suef':
        return governorateBeniSuef;
      case 'minya':
        return governorateMinya;
      case 'assiut':
        return governorateAssiut;
      case 'sohag':
        return governorateSohag;
      case 'qena':
        return governorateQena;
      case 'luxor':
        return governorateLuxor;
      case 'aswan':
        return governorateAswan;
      case 'red_sea':
        return governorateRedSea;
      case 'new_valley':
        return governorateNewValley;
      case 'matrouh':
        return governorateMatrouh;
      case 'north_sinai':
        return governorateNorthSinai;
      case 'south_sinai':
        return governorateSouthSinai;
      default:
        return key; // Unknown key: show it as is instead of crashing.
    }
  }
}