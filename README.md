# Midway Inn Palisades website

Static site: `index.html` (public), `admin.html` (owner), `data.json` (all content), `images/`.

## 1. Test locally (Ubuntu)
    cd midway-inn
    python3 -m http.server 8000
Open http://localhost:8000 (opening the file directly will not load data.json).

## 2. Put it on GitHub
    sudo apt update && sudo apt install -y git
    git config --global user.name "Your Name"
    git config --global user.email "you@example.com"
1. On github.com click New repository, name it `midway-inn`, keep it empty.
2. In VS Code: File > Open Folder > midway-inn, then Terminal > New Terminal:

        git init -b main
        git add .
        git commit -m "First version"
        git remote add origin https://github.com/YOUR-USERNAME/midway-inn.git
        git push -u origin main
   When asked for a password, paste a personal access token (or run `gh auth login` first).

## 3. Host it free with GitHub Pages
Repository > Settings > Pages > Source: Deploy from a branch > main, folder / (root) > Save.
Your site appears at https://YOUR-USERNAME.github.io/midway-inn/ after about a minute.

## 4. Use the admin page
1. GitHub > Settings > Developer settings > Personal access tokens > Fine-grained tokens > Generate.
   Repository access: only `midway-inn`. Permissions: Contents = Read and write.
2. Open https://YOUR-USERNAME.github.io/midway-inn/admin.html, enter username, repo and token.
3. Add hero slides, change prices, upload photos, then Save and publish.
Keep the token private. Before editing files in VS Code again, run `git pull`, because admin saves are commits on GitHub.
