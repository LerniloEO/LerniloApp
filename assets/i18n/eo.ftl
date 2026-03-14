# Navigation
nav-home = Hejmo
nav-vocabularies = Vortprovizoj
nav-favorites = Fovoritoj
nav-settings = Agordoj

nav-favorites-not-implemented = Fovoritoj ankoraŭ ne estas efektivigita.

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

# Vocabulary Lists
vocab-list-list-subtitle = { $count ->
        [one] { $count } vorto
        *[other] { $count } vortoj
    }
vocab-list-empty = Malplena vortlisto.

vocab-list-name = Nomo
vocab-list-update-button = Ĝisdatigi
vocab-list-delete-button = Forigi

vocab-source = Fonto
vocab-translation = Traduko
vocab-update-button = Ĝisdatigi
vocab-delete-button = Forigi

# Vocab Practice
vocab-practice-title = Vorttrejnado
vocab-practice-multiple-choice-question-label = Kio estas la traduko de:
vocab-practice-next-question-button = Sekva demando
vocab-practice-finish-button = Fini
vocab-practice-progress = Demando { $current } el { $total }
vocab-practice-results-title = Rezultoj de trejnado
vocab-practice-results-passed = Bone farite!
vocab-practice-results-failed = Daŭrigu praktikon!
vocab-practice-results-score = Via rezulto
vocab-practice-results-score-percentage = { $percentage }%
vocab-practice-results-back-button = Reen al vortlisto

# Eraraj mesaĝoj
error-title = Eraro
error-loading-data = Ne eblis ŝargi datumojn
error-loading-vocab-lists = Malsukcesis ŝargi vortlistojn
error-loading-vocab-list-details = Malsukcesis ŝargi vortlistajn detalojn
error-loading-practice = Malsukcesis ŝargi vortprovizan trejnaddatumojn
error-no-data = Neniu disponebla datumoj
error-practice-type-unknown = Nekonata trejnada tipo: { $type }
error-retry-button = Reprovi

# Dialogoj
button-ok = Bone
button-cancel = Nuligi
button-delete = Forigi
button-discard = Forĵeti ŝanĝojn

confirm-delete-title = Konfirmi forigos
confirm-delete-message = Ĉu vi certe volas forigi { $item }?
confirm-discard-changes-title = Forĵeti ŝanĝojn?
confirm-discard-changes-message = Ĉu vi certe volas forĵeti viajn ŝanĝojn?

# Vortredakta dialogo
vocab-update-dialog-title = Redakti vorton
vocab-update-dialog-submit = Konservi

# Course View
course-progress = { $completed }/{ $total }
unit-progress = { $completed }/{ $total } { $total ->
        [one] leciono
       *[other] lecionoj
    } kompletigitaj