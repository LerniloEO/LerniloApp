# Navigation
nav-home = Home
nav-vocabularies = Vocabularies
nav-favorites = Favorites
nav-settings = Settings

nav-favorites-not-implemented = Favorites is not implemented yet.

# Login and Signup Screen
login-title = Please log in to continue
login-submit-button = Log In
login-forgot-password = Forgot password
login-create-account = Create account

signup-title = Please sign up to continue
signup-submit-button = Sign Up
signup-failed = Signup failed
signup-email-already-in-use = An account with this email already exists.
signup-failed-dismiss = Dismiss

auth-email-label = Email
auth-password-label = Password
auth-password-confirm-label = Confirm Password
auth-username-label = Username
auth-password-reset-not-implemented = Password reset is not implemented yet.

auth-validation-invalid-email = Please enter a valid email address!
auth-validation-password-too-short = Password must be at least {$minChars} {$minChars ->
        [one] character
       *[other] characters
    } long!
auth-validation-password-too-long = Password must be at most {$maxChars} {$maxChars ->
        [one] character
       *[other] characters
    } long!
auth-validation-passwords-no-match = Passwords do not match!
auth-validation-username-required = Please enter your username!
auth-validation-username-too-long = Username must be at most {$maxChars} {$maxChars ->
        [one] character
       *[other] characters
    } long!


# Misc
not-implemented = { $name } is not implemented yet.

# Settings
settings-appearance = Appearance
settings-appearance-theme-mode = Theme
settings-appearance-theme-mode-light = Light
settings-appearance-theme-mode-dark = Dark
settings-appearance-theme-mode-system = System
settings-appearance-theme-mode-select-label = Select Theme Mode

settings-language = Language
settings-language-select-label = Select Language

settings-theme = {$themeMode ->
        [dark] Dark
        [light] Light
        [system] System
        *[other] Unknown Theme
    }

# Vocabulary Lists
vocab-list-list-subtitle = { $count ->
        [one] { $count } vocabulary
        *[other] { $count } vocabularies
    }
vocab-list-empty = Empty vocabulary list.

vocab-list-name = Name
vocab-list-update-button = Update
vocab-list-delete-button = Delete

vocab-source = Source
vocab-translation = Translation
vocab-update-button = Update
vocab-delete-button = Delete

# Vocab Practice
vocab-practice-title = Vocabulary Practice
vocab-practice-multiple-choice-question-label = What is the translation of:
vocab-practice-next-question-button = Next Question
vocab-practice-finish-button = Finish
vocab-practice-progress = Question { $current } of { $total }
vocab-practice-results-title = Practice Results
vocab-practice-results-passed = Great job!
vocab-practice-results-failed = Keep practicing!
vocab-practice-results-score = Your Score
vocab-practice-results-score-percentage = { $percentage }%
vocab-practice-results-back-button = Back to Vocabulary List

# Error Messages
error-title = Error
error-loading-data = Failed to load data
error-loading-vocab-lists = Failed to load vocabulary lists
error-loading-vocab-list-details = Failed to load vocabulary list details
error-loading-practice = Failed to load vocabulary practice data
error-no-data = No data available
error-practice-type-unknown = Unknown practice type: { $type }
error-retry-button = Retry

# Dialogs
button-ok = OK
button-cancel = Cancel
button-delete = Delete
button-discard = Discard

confirm-delete-title = Confirm Deletion
confirm-delete-message = Are you sure you want to delete { $item }?
confirm-discard-changes-title = Discard Changes?
confirm-discard-changes-message = Are you sure you want to discard your changes?

# Vocabulary Update Dialog
vocab-update-dialog-title = Edit Vocabulary
vocab-update-dialog-submit = Save

# Course View
course-progress = { $completed }/{ $total }
unit-progress = { $completed }/{ $total } { $total ->
        [one] lesson
       *[other] lessons
    } completed