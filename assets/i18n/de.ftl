# Navigation
nav-home = Home
nav-vocabularies = Vokabeln
nav-favorites = Favoriten
nav-settings = Einstellungen

nav-favorites-not-implemented = Favoriten sind noch nicht implementiert.

# Login and Signup Screen
login-title = Bitte melde dich an, um fortzufahren
login-submit-button = Anmelden
login-forgot-password = Passwort vergessen
login-create-account = Konto erstellen

signup-title = Bitte registriere dich, um fortzufahren
signup-submit-button = Registrieren
signup-failed = Registrierung fehlgeschlagen
signup-email-already-in-use = Ein Konto mit dieser E-Mail existiert bereits.
signup-failed-dismiss = Schließen

auth-email-label = E-Mail
auth-password-label = Passwort
auth-password-confirm-label = Passwort bestätigen
auth-username-label = Anzeigename
auth-password-reset-not-implemented = Passwort-Zurücksetzung ist noch nicht implementiert.

auth-validation-invalid-email = Bitte gib eine gültige E-Mail-Adresse ein!
auth-validation-password-too-short = Das Passwort muss mindestens {$minChars} Zeichen lang sein!
auth-validation-password-too-long = Das Passwort darf maximal {$maxChars} Zeichen lang sein!
auth-validation-passwords-no-match = Die Passwörter stimmen nicht überein!
auth-validation-username-required = Bitte gib deinen Anzeigenamen ein!
auth-validation-username-too-long = Der Anzeigename darf maximal {$maxChars} Zeichen lang sein!

# Settings
settings-appearance = Aussehen
settings-appearance-theme-mode = Thema
settings-appearance-theme-mode-light = Hell
settings-appearance-theme-mode-dark = Dunkel
settings-appearance-theme-mode-system = System
settings-appearance-theme-mode-select-label = Wähle den Thema-Modus

settings-language = Sprache
settings-language-select-label = Sprache auswählen

settings-theme = {$themeMode ->
        [dark] Dunkel
        [light] Hell
        [system] System
        *[other] Unbekanntes Thema
    }

# Vocabulary Lists
vocab-list-list-subtitle = { $count ->
        [one] { $count } Vokabel
        *[other] { $count } Vokabeln
    }
vocab-list-empty = Leere Vokabelliste.

vocab-list-name = Name
vocab-list-update-button = Aktualisieren
vocab-list-delete-button = Löschen

vocab-source = Wort
vocab-translation = Übersetzung
vocab-update-button = Aktualisieren
vocab-delete-button = Löschen

# Vocab Practice
vocab-practice-title = Vokabeltraining
vocab-practice-multiple-choice-question-label = Was ist die Übersetzung von:
vocab-practice-next-question-button = Nächste Frage
vocab-practice-finish-button = Beenden
vocab-practice-progress = Frage { $current } von { $total }
vocab-practice-results-title = Ergebnisse
vocab-practice-results-passed = Gut gemacht!
vocab-practice-results-failed = Versuche es noch einmal!
vocab-practice-results-score = Dein Ergebnis
vocab-practice-results-score-percentage = { $percentage }%
vocab-practice-results-back-button = Zurück zur Vokabelliste

# Error Messages
error-title = Fehler
error-loading-data = Daten konnten nicht geladen werden
error-loading-vocab-lists = Fehler beim Laden der Vokabellisten
error-loading-vocab-list-details = Fehler beim Laden der Vokabellistendetails
error-loading-practice = Fehler beim Laden der Vokabeltrainingsdaten
error-no-data = Keine Daten verfügbar
error-practice-type-unknown = Unbekannter Übungstyp: { $type }
error-retry-button = Erneut versuchen

# Dialoge
button-ok = OK
button-cancel = Abbrechen
button-delete = Löschen
button-discard = Verwerfen

confirm-delete-title = Löschen bestätigen
confirm-delete-message = Möchtest du { $item } wirklich löschen?
confirm-discard-changes-title = Änderungen verwerfen?
confirm-discard-changes-message = Möchtest du deine Änderungen wirklich verwerfen?

# Vokabel-Bearbeitungsdialog
vocab-update-dialog-title = Vokabel bearbeiten
vocab-update-dialog-submit = Speichern

# Course View
course-progress = { $completed }/{ $total }
unit-progress = { $completed }/{ $total } { $total ->
        [one] Lektion
       *[other] Lektionen
    } abgeschlossen