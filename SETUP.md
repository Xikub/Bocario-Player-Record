# One-time setup — publishing the player record

Follow this once. Afterwards, updating the page is a single double-click.

---

## ⚠️ Before anything else

**This repository will be public. Only ever put the player page in it.**

Never publish `Bocarian-Campaign` — that repo holds the DM-only half of `Player Knowledge.md`, every prep sheet, the stat blocks, and the private campaign title. Publishing it would hand the players the entire campaign.

Also worth checking right now: go to `github.com/Xikub/Bocarian-Campaign` in a private browser window. If the page loads without logging in, that repo is already public and needs fixing — Settings → General → scroll to the bottom → Change repository visibility → Private.

---

## Step 1 — Put the folder in place

Copy this whole folder to:

```
E:\Github\Bocario-Player-Record
```

It should contain `index.html`, `README.md`, `.gitattributes`, `publish.bat` and this file.

## Step 2 — Make the GitHub repository

1. Go to **github.com/new**.
2. Repository name: **Bocario-Player-Record**
3. Visibility: **Public** (GitHub Pages needs this on a free account).
4. Do **not** tick "Add a README" — there is one already.
5. Click **Create repository**.

## Step 3 — Push it the first time

Open a terminal in `E:\Github\Bocario-Player-Record` (in File Explorer, type `cmd` in the address bar and press Enter), then paste:

```
git init -b main
git add .
git commit -m "Player record for the Jetsharks"
git remote add origin https://github.com/Xikub/Bocario-Player-Record.git
git push -u origin main
```

If it asks you to sign in to GitHub, do so — that stores the credentials for future pushes.

## Step 4 — Switch on GitHub Pages

1. In the new repository, go to **Settings** → **Pages** (left sidebar).
2. Under **Build and deployment**, set **Source** to *Deploy from a branch*.
3. Branch: **main**, folder: **/ (root)**. Click **Save**.
4. Wait a minute or two, then refresh. The page will show your live URL:

```
https://xikub.github.io/Bocario-Player-Record/
```

That is the link to give the players. It never changes, and always shows the latest version you've pushed.

## Step 5 — Connect the folder to Claude (optional but recommended)

In the Claude desktop app, add `E:\Github\Bocario-Player-Record` as a second connected folder on the Bocario project. Claude can then write updates straight into `index.html` without you copying anything.

---

## Updating the page afterwards

1. Ask Claude to refresh the player record — it rewrites `index.html` in this folder.
2. Double-click **`publish.bat`**.
3. Done. The live URL updates within a minute or so.

Players keep the same link forever.

---

## If something breaks

- **`git` is not recognised** — Git isn't installed or isn't on your PATH. Install from `git-scm.com`.
- **Push rejected / asks for a password** — GitHub no longer accepts account passwords on the command line. Sign in through the browser prompt, or create a personal access token and use that as the password.
- **Pages shows a 404** — give it five minutes on first publish, and check Settings → Pages says it's deployed from `main` / root.
- **Changes aren't showing** — hard-refresh the browser (Ctrl+F5). Pages caches aggressively.
