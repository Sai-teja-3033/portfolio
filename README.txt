SETUP: Supabase (videos + admin login) + GitHub Pages (website) - all free, no card. About 25 minutes.

PART 1 - SUPABASE
1. Sign up at supabase.com > New project (free). Wait until it is ready.
2. Authentication > Users > "Add user": enter YOUR email + a strong password, tick "Auto confirm". This is your admin login.
3. Authentication > Sign In / Providers: turn OFF "Allow new users to sign up".
4. Open setup.sql, change YOUR_EMAIL@example.com to the same email, copy everything.
   Supabase > SQL Editor > New query > paste > Run. (This creates your data table, the 50 MB media bucket and security rules.)
5. Project Settings > API: copy the Project URL and the anon / publishable key.
6. Open config.js and paste them in (replace the two placeholder values). Keep the quotes.

PART 2 - GITHUB PAGES (the website)
7. Create a free GitHub account > New repository (name: portfolio, PUBLIC).
8. Upload index.html, admin.html, config.js to the repository (Add file > Upload files).
9. Add the keep-awake file: Add file > Create new file. In the name box type:  .github/workflows/keepalive.yml
   Paste the contents of the keepalive.yml file from this zip. Commit.
   (It pings Supabase daily so the free project does not pause.)
10. Settings > Pages > Deploy from a branch > main / (root) > Save. Wait 1-2 minutes.
    Your site: https://YOURNAME.github.io/portfolio/

PART 3 - ADD YOUR WORK
11. Open https://YOURNAME.github.io/portfolio/admin.html > log in with the email/password from step 2.
12. Upload desktop + mobile hero photos, add vertical videos (up to 50 MB each), fill in your details > Save.
    Changes show instantly (just refresh the site).

NOTES
- Free Supabase limits: 1 GB storage, 5 GB bandwidth per month. Compress reels to ~10-15 MB each to serve more visitors.
- If the site ever stops loading videos, Supabase may have paused the project: open supabase.com > your project > Restore.
- GitHub turns off scheduled jobs after 60 days with no activity in the repo. Open the Actions tab and re-enable it if that happens, or just make a small edit now and then.
