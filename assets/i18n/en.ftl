# Navigation
# TODO: should they be used as app bar labels too?
nav-home = Home
nav-search = Search
nav-favorites = Favorites
nav-settings = Settings

nav-favorites-not-implemented = Favorites is not implemented yet.
nav-search-not-implemented = Search is not implemented yet.

# User
# TODO: remove?
user-login = Login
user-logout = Logout
user-see-data = See user data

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

# Home Screen
home-user-info =
    Name : { $name }
    Email: { $email }
    IsSuperuser: { $isSuperuser }
    ID: { $id }
home-user-info-button = See User Data
home-logout-button = Log Out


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