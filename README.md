# My Doom Emacs config

## Setup

```sh
git clone <this repo> ~/.config/doom
doom sync
```

That's it — Emacs will start fine with no further setup. Everything below is optional.

## Optional: Google Calendar sync (org-gcal)

Only needed if you want org-agenda synced with Google Calendar.

1. Create an OAuth client in Google Cloud Console (Calendar API enabled).
2. `cp secrets.example.el secrets.el`
3. Fill in your client id/secret, email, and calendar id in `secrets.el`.

`secrets.el` is gitignored and never committed. Without it, `org-gcal` is
still loaded but simply has no credentials.

## Optional: GPG-encrypted token cache

If you have GPG set up and want org-gcal's cached OAuth token encrypted at
rest, set `my/gpg-key-id` to your key id in `secrets.el` (see the commented
example there). Skipped entirely if unset.

## Tools this config sets up

- **org-roam / org-roam-ui** — zettelkasten-style notes, with a web graph view.
  Change `org-roam-directory` in `config.el` to wherever you keep notes.
- **org-gcal** — optional Google Calendar sync, see above.
- **doom-gruvbox** theme.
