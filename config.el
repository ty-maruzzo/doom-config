;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-one)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; ---------------------------------------------------------------------------
;; ORG-GCAL (optional) -- two-way sync between Google Calendar and org-agenda.
;; Requires a Google Cloud OAuth client (id + secret) and is completely
;; optional: if you don't use Google Calendar, delete this whole block and
;; remove `org-gcal' from packages.el.
;;
;; Sensitive values (OAuth client id/secret, email, calendar ids) live in
;; secrets.el, which is gitignored. Copy secrets.example.el to secrets.el and
;; fill in your own values. Without secrets.el, `load!' below is a no-op and
;; org-gcal simply won't have credentials (it won't error).
(load! "secrets" nil t)
(require 'org-gcal)
(setq org-agenda-files (append org-agenda-files '("~/org/schedule.org")))
(setq org-gcal-remove-api-cancelled-events t)

;; GPG/plstore encryption (optional) -- encrypts org-gcal's cached OAuth
;; token at rest with your own GPG key. Skip this if you don't have GPG set
;; up; org-gcal will just store its token unencrypted.
(when-let (gpg2 (executable-find "gpg2"))
  (setq epg-gpg-program gpg2))
(require 'plstore)
;; `my/gpg-key-id' is set in secrets.el (optional).
(when (bound-and-true-p my/gpg-key-id)
  (add-to-list 'plstore-encrypt-to my/gpg-key-id))
(setq plstore-cache-passphrase-for-symmetric-encryption t)
(setq epg-pinentry-mode 'loopback)

;; ---------------------------------------------------------------------------
;; Misc tools I use day-to-day
(setq org-babel-python-command "python3")   ; run Python org-babel blocks with python3
(add-to-list 'exec-path "~/.local/bin/")    ; pipx/uv-installed CLI tools

;; ---------------------------------------------------------------------------
;; ORG-ROAM + ORG-ROAM-UI -- my note-taking / zettelkasten setup. Requires
;; the `org-roam' and `org-roam-ui' packages (declared in packages.el).
;; Change `org-roam-directory' to wherever you want your notes to live.
(setq org-roam-directory "~/Desktop/Notes/Python")
(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start t))
(setq org-roam-capture-templates
      '(("a" "Atomic" plain "%?"
         :target (file+head "ATOMIC/${slug}.org"
                            "#+title: ${title}\n") :unnarrowed t)

        ;; This one will ask you "Subfolder:" so you can type "Python" or "Algorithms"
        ("r" "Reference" plain "%?"
         :target (file+head "Reference/${slug}.org"
                            "#+title: ${title}\n") :unnarrowed t)

        ("f" "Flux" plain "%?"
         :target (file+head "Flux/${slug}.org"
                            "#+title: ${title}\n") :unnarrowed t)

        ("i" "Index" plain "%?"
         :target (file+head "Index/${slug}.org"
                            "#+title: ${title}\n#+filetags: :index:\n* Connections\n") :unnarrowed t)

        ("s" "Source" plain "%?"
         :target (file+head "Sources/${slug}.org"
                            "#+title: ${title}\n#+filetags: :source:\n") :unnarrowed t)

        ("t" "Tag/Hub" plain "%?"
         :target (file+head "Tags/${slug}.org"
                            "#+title: ${title}\n#+filetags: :hub:\n* Connections\n") :unnarrowed t)))
(after! org-roam
  (setq org-roam-completion-everywhere nil))

;; SPC-\ toggles the LaTeX preview at point in org buffers.
(map!
      :leader
      :after org
      :map org-mode-map
      "\\" #'org-latex-preview)

;; Overrides the `doom-theme' set near the top of this file -- this is the
;; theme I actually use day to day. Just personal preference, change freely.
(setq doom-theme 'doom-gruvbox)

;; Hardware-specific (optional): remaps the ¥ key to \ for JIS/Japanese
;; keyboards, where ¥ sits where \ would be on a US layout. Remove this if
;; you're not on a JIS keyboard.
(define-key key-translation-map (kbd "¥") (kbd "\\"))

;; Falls back to Doom's default splash if this image isn't present on disk
;; (e.g. on a fresh clone of this config).
(when (file-exists-p (expand-file-name "~/Downloads/scraped.jpg"))
  (setq fancy-splash-image "~/Downloads/scraped.jpg"))
