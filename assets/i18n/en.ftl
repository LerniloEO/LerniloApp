# Navigation
nav-home = Home
nav-settings = Settings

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

# Error Messages
error-title = Error
error-loading-data = Failed to load data
error-no-data = No data available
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