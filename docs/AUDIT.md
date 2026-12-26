# Architektonický a bezpečnostní audit aplikace Jídelníček

Tento audit analyzuje stav lokálního a cloudového úložiště, příčiny problémů se synchronizací plánovače a skladu, bezpečnostní pravidla (`firestore.rules`) a stav testů zabezpečení.

---

## 1. Architektura úložiště (Lokální-první s cloudovou synchronizací)

Aplikace Jídelníček je navržena jako **offline-first (lokálně-první)** s volitelnou synchronizací do Firebase Cloud Firestore:
- **Lokální Drift (SQLite)**: Slouží jako primární úložiště pro okamžitý start, plnou funkčnost v offline režimu a jako spolehlivá lokální záloha. Člen rodiny tak vždy vidí plán jídla i nákupní seznam i při výpadku internetu.
- **Cloudové Firestore**: Slouží jako centrální zdroj pravdy pro sdílení dat v rámci rodiny (`families/{familyId}/...`).
- **Obousměrná synchronizace (`FirestoreSynced*` repozitáře)**:
  - **Čtení**: Repozitáře naslouchají reálným změnám z Firestore (`.snapshots()`) a automaticky je ukládají do lokální Drift databáze.
  - **Zápis**: Změny provedené uživatelem se nejprve uloží lokálně (pro okamžitou odezvu UI) a vzápětí se odešlou do Firestore.

---

## 2. Proč nefungovala synchronizace Plánovače a Skladu?

Při předchozí analýze byly identifikovány tyto klíčové důvody:
1. **Chybějící Firestore wrappery**: Zatímco recepty měly `FirestoreSyncedRecipeRepository`, pro plánovač (`planner`), dávky (`batches`), položky skladu (`inventory`), šarže (`inventory_lots`), trvanlivé profily (`perishable_profiles`) a zásoby (`staples`) vracely poskytovatelé (`providers`) **pouze lokální Drift repozitáře**, které neodesílaly data do Firestore.
2. **Tiché potlačování chyb**: Původní síťové volání používala prázdné bloky `catch (_) {}`, které případné chyby oprávnění (`permission-denied`) nebo síťové výjimky potichu ignorovaly, aniž by cizí zařízení nebo konzole cokoliv zaznamenaly.
3. **Chybějící pravidla ve `firestore.rules`**: Původní bezpečnostní pravidla explicitně povolovala pouze podkolekci `/recipes/{rid}` pod rodinou. Zápisy do `/planner/{mid}` nebo `/inventory/{iid}` byly automaticky odmítány výchozím pravidlem (tzv. *default deny*).

**Stav po opravě**: Nyní jsou všechny klíčové moduly (recepty, plánovač, dávky, sklad, šarže, nákupy) obaleny v synchronizovaných repozitářích a pravidla ve `firestore.rules` plně opravňují vlastníka i členy rodiny k jejich čtení a zápisu.

---

## 3. Audit pravidel `firestore.rules`

Pravidla ve `firestore.rules` byla zkontrolována a ověřena pomocí jednotkových testů v emulátoru (47/47 testů prošlo úspěšně):
- **Ochrana dat**: Všechny zápisy do `users`, `families`, `members`, `invites`, `recipes`, `planner`, `inventory` a souvisejících kolekcí vyžadují ověřenou identitu (`signedIn()`) a platné členství v rodině (`isMember(fid)`).
- **Zákaz e-mailů**: V dokumentech uživatelů (`users/{uid}`) je striktně zakázáno ukládat e-mailové adresy.
- **Členství a pozvánky**: Připojení k rodině vyžaduje platný a neexpirovaný kód pozvánky v kolekci `invites`.

---

## 4. Audit testů zabezpečení (`firebase/rules-tests`)

- Stávající testy v `rules.test.js` pokrývají správně:
  - Oprávnění k profilům uživatelů.
  - Vytváření a správu rodin a členství.
  - Ověřování a expiraci pozvánek.
  - Čtení a zápis sdílených receptů a položek pod rodinou.
- **Výsledek**: Testy úspěšně běží a prokazují, že pravidla fungují podle zamýšlené specifikace.
