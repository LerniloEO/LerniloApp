# Navigation
nav-home = Home
nav-search = Suche
nav-favorites = Favoriten
nav-settings = Einstellungen

nav-favorites-not-implemented = Favoriten sind noch nicht implementiert.
nav-search-not-implemented = Suche ist noch nicht implementiert.

# User
user-login = Anmelden
user-logout = Abmelden
user-see-data = Siehe deine Daten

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

# Home Screen
home-user-info =
    Name : { $name }
    Email: { $email }
    IsSuperuser: { $isSuperuser }
    ID: { $id }
home-user-info-button = Siehe deine Daten
home-logout-button = Abmelden


# Settings
settings-appearance = Aussehen
settings-appearance-theme-mode = Thema
settings-appearance-theme-mode-light = Hell
settings-appearance-theme-mode-dark = Dunkel
settings-appearance-theme-mode-system = System
settings-appearance-theme-mode-select-label = Wähle den Thema-Modus

settings-language = Sprache
settings-language-select-label = Sprache auswählen
settings-language-en = Englisch
settings-language-de = Deutsch

settings-theme = {$themeMode ->
        [dark] Dunkel
        [light] Hell
        [system] System
        *[other] Unbekanntes Thema
    }