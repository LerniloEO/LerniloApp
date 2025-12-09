# Navigation
nav-home = Hejmo
nav-search = Serĉo
nav-favorites = Fovoritoj
nav-settings = Agordoj

nav-favorites-not-implemented = Fovoritoj ankoraŭ ne estas efektivigita.
nav-search-not-implemented = Serĉo ankoraŭ ne estas efektivigita.

# User
user-login = Ensaluti
user-logout = Elsaluti
user-see-data = Vidi uzantajn datumojn

# Login and Signup Screen
login-title = Bonvolu ensaluti por daŭrigi
login-submit-button = Ensaluti
login-forgot-password = Forgesis pasworton?
login-create-account = Krei konton

signup-title = Bonvoli registriĝi por daŭrigi
signup-submit-button = Registriĝi
signup-failed = Registriĝo malsukcesis
signup-email-already-in-use = Jam eksistas konto kun ĉi tiu retpoŝtadreso.
signup-failed-dismiss = Fermi

auth-email-label = Retpoŝtadreso
auth-password-label = Pasvorto
auth-password-confirm-label = Konfirmi pasvorton
auth-username-label = Uzantnomo
auth-password-reset-not-implemented = Restarigo de pasvorto ankoraŭ ne estas efektivigita.

auth-validation-invalid-email = Bonvolu enmeti validan retpoŝtadreson!
# TODO: translate!!!
auth-validation-password-too-short = La pasvorto devas esti almenaŭ {$minChars} {$minChars ->
        [one] signo
       *[other] signoj
    } longa!
auth-validation-password-too-long = La pasvorto devas esti maksimume {$maxChars} {$maxChars ->
        [one] signo
       *[other] signoj
    } longa!
auth-validation-passwords-no-match = La pasvortoj ne kongruas!
auth-validation-username-required = Bonvolu enmeti vian uzantnomon!
auth-validation-username-too-long = La uzantnomo devas esti maksimume {$maxChars} {$maxChars ->
        [one] signo
       *[other] signoj
    } longa!

# Misc
not-implemented = { $name } akoraŭ ne estas efektivigita.

# Home Screen
home-user-info =
    Nomo: { $name }
    Retpoŝtadreso: { $email }
    Ĉu superuzanto: { $isSuperuser }
    ID: { $id }
home-user-info-button = Vidi uzantajn datumojn
home-logout-button = Elsaluti


# Settings
settings-appearance = Aspekto
settings-appearance-theme-mode = Temo
settings-appearance-theme-mode-light = Luma
settings-appearance-theme-mode-dark = Malluma
settings-appearance-theme-mode-system = Sistemo
settings-appearance-theme-mode-select-label = Elekti temreĝimon

settings-language = Lingvo
settings-language-select-label = Elekti lingvon

settings-theme = {$themeMode ->
        [dark] Malluma
        [light] Luma
        [system] Sistemo
        *[other] Nekonata temo
    }