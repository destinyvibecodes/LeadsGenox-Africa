# Push LeadsGenox to GitHub

## Step 1 — Copy project to a permanent folder (recommended)

The Cursor temp folder may be deleted later. Copy the whole `leads-genox` folder to e.g.:

`C:\Users\DELL\Documents\LeadsGenox`

## Step 2 — Install Git (if needed)

Download: https://git-scm.com/download/win  
Or in PowerShell (Admin):

```powershell
winget install Git.Git -e --source winget --accept-package-agreements --accept-source-agreements
```

Close and reopen Cursor/terminal after install.

## Step 3 — Create a GitHub repository

1. Go to https://github.com/new
2. Repository name: `leadsgenox` (or `LeadsGenox`)
3. **Public** (required for free GitHub Pages)
4. Do **not** add README, .gitignore, or license (we already have files)
5. Click **Create repository**

## Step 4 — Push from PowerShell

Replace `YOUR_USERNAME` with your GitHub username and use your folder path:

```powershell
cd "C:\Users\DELL\Documents\LeadsGenox"

git init
git add .
git commit -m "Initial commit: LeadsGenox marketing site with day/night mode"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/leadsgenox.git
git push -u origin main
```

GitHub will ask you to sign in (browser or personal access token).

## Step 5 — Enable GitHub Pages (live website)

1. Repo → **Settings** → **Pages**
2. **Build and deployment** → Source: **GitHub Actions**
3. After the workflow runs, your site will be at:  
   `https://YOUR_USERNAME.github.io/leadsgenox/`

The repo includes `.github/workflows/pages.yml` to deploy automatically on every push to `main`.

## Alternative — GitHub Desktop

1. Install https://desktop.github.com/
2. **File → Add local repository** → select your `LeadsGenox` folder
3. **Publish repository** to GitHub
