;;; secrets.el -*- lexical-binding: t; -*-
;; Copy this file to secrets.el and fill in your own values.
;; secrets.el is gitignored so your credentials never get committed.

(setq org-gcal-client-id "YOUR_GOOGLE_OAUTH_CLIENT_ID"
      org-gcal-client-secret "YOUR_GOOGLE_OAUTH_CLIENT_SECRET"

      org-gcal-fetch-file-alist
      '(("your-email@gmail.com" . "/path/to/org/schedule.org")
        ("YOUR_CALENDAR_IMPORT_ID@import.calendar.google.com" . "/path/to/org/schedule.org")))

;; Optional: your GPG key id, used to encrypt org-gcal's cached token.
;; Leave unset if you don't use GPG encryption.
;; (setq my/gpg-key-id "YOUR_GPG_KEY_ID")
