import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Maps Firebase exception codes to user-friendly Czech messages and hints.
class FirebaseErrorMapper {
  static String mapError(Object error) {
    String? code;
    if (error is FirebaseAuthException) {
      code = error.code;
    } else if (error is FirebaseException) {
      code = error.code;
    } else {
      code = error.toString();
    }

    switch (code) {
      case 'permission-denied':
        return 'Nedostatečná oprávnění. (Tip: Zkontrolujte, zda jste přihlášeni a máte přístup k této rodině.)';
      case 'unavailable':
        return 'Služba je momentálně nedostupná. (Tip: Zkontrolujte připojení k internetu.)';
      case 'deadline-exceeded':
        return 'Vypršel časový limit operace. (Tip: Zkuste to prosím znovu.)';
      case 'network-request-failed':
        return 'Selhalo síťové připojení. (Tip: Zkontrolujte připojení k internetu.)';
      case 'popup-blocked':
        return 'Vyskakovací okno bylo zablokováno prohlížečem. (Tip: Povolte vyskakovací okna pro tuto stránku.)';
      case 'popup-closed-by-user':
        return 'Přihlašovací okno bylo zavřeno uživatelem.';
      case 'operation-not-allowed':
        return 'Tato operace není povolená.';
      case 'invalid-credential':
        return 'Neplatné přihlašovací údaje nebo vypršela platnost tokenu.';
      case 'user-disabled':
        return 'Tento uživatelský účet byl zablokován.';
      case 'too-many-requests':
        return 'Příliš mnoho požadavků. Zkuste to prosím za chvíli.';
      case 'email-already-in-use':
        return 'E-mailová adresa je již používána jiným účtem.';
      case 'weak-password':
        return 'Zvolené heslo je příliš slabé.';
      case 'account-exists-with-different-credential':
        return 'Účet s tímto e-mailem již existuje s jinou metodou přihlášení.';
      default:
        return 'Došlo k neočekávané chybě: $error';
    }
  }
}
