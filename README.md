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
2. Open https://midway-inn.vercel.app/admin.html. There is no separate admin password: connect with GitHub username `Mussa-chad`, repository `midway-inn`, branch `main`, and the token you created.
3. Add hero slides, change prices, upload photos, then Save and publish.
Keep the token private. Admin saves commit changes to GitHub; before editing files in VS Code again, run `git pull`.

## 5. Enable booking requests and shared room availability
The booking form uses Supabase to save requests and share confirmed room availability between visitors.

1. Create a Supabase project and open its SQL Editor. Run the contents of `supabase-setup.sql`.
2. In Project Settings > API, copy the Project URL and the `anon`/publishable public key (never use the `service_role` secret).
3. Open the admin page, connect as above, enter the Supabase URL and public key under **Booking availability**, then press **Save and publish**.
4. In Supabase Table Editor, open `bookings` to review requests. Change a request's `status` from `pending` to `confirmed` or `rejected`. Overlapping confirmed dates for the same room are prevented by the database. A room becomes available again on its checkout date.

Submitting the form saves a pending request and opens WhatsApp with its nickname, booking code, room, dates, guests, and total prefilled. The guest must tap **Send** in WhatsApp. The private PIN is not included in the message. Only confirmed bookings block room selection.
