# KVCC setup (15 minutes, free tier is enough to start)

## A. Put the site online
Upload ALL these files to one folder on your host (Netlify, Cloudflare Pages, GitHub Pages or cPanel):
index.html, about.html, ministries.html, media.html, events.html, join.html, giving.html, contact.html, admin.html, kvcc-core.js, kvcc-config.js, sw.js, manifest.webmanifest, vercel.json, robots.txt, sitemap.xml
(This version has no photos or images, so no image files are needed.) The site must be served over https for the install-as-app and offline features.

## B. Turn on the shared online database (so every phone sees updates)
1. Create a free project at supabase.com.
2. SQL Editor > paste schema.sql > Run.
3. Authentication > Users > Add user (email + password) for the Bishop. Add one user per leader.
4. Project Settings > API: copy the Project URL and the anon public key into kvcc-config.js.
5. Open admin.html and sign in with that email. The first person to sign in becomes Bishop; set other leaders' roles in Settings.
MP3s then upload to online storage automatically, which keeps the pages fast.
6. Authentication > Sign In / Providers: turn OFF "Allow new users to sign up", so only the leaders you add by hand can sign in.

## C. Before you share the link
- Ask a Luganda speaker to review the LG list near the top of the index.html script.
- Mobile Money giving is intentionally not included yet (needs an MTN/Airtel merchant account).

## D. New features
- **Search and sharing:** the pages assume your domain is https://kvcckamuzinda.com. If it is different, find and replace that address in all .html files, sitemap.xml and robots.txt.
- **Google Maps listing:** a Google Business Profile has to be created and verified by you at business.google.com (search "Kamuzinda Victory Christian Church", add the address, hours and photos). The site already links to Google Maps and tells search engines where the church is.
- **Luganda:** the extra Luganda wording is a first draft. Ask a Luganda speaker to review the LGX list near the end of the script in each page.
- **Admin:** new tabs "Cells & Groups", "Video Albums" and "Youth & Sunday School" (programmes and sign-ups). Group joins, youth registrations and child registrations arrive in the sign-ups list.
