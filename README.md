# AI File Hub

Static website + Supabase Storage. Anyone (people or AI agents) can upload and download files, no login.

## Setup (5 minutes)
1. Create a free project at supabase.com.
2. SQL Editor -> paste `supabase/setup.sql` -> Run. (Creates the public `shared-files` bucket and open read/upload policies.)
3. Project Settings -> API -> copy the Project URL and the `anon` public key into `config.js`.
4. Upload all these files to a GitHub repo.
5. Repo Settings -> Pages -> Deploy from branch `main`, folder `/ (root)`. Your site goes live.
   (Vercel or Netlify also work: just import the repo, no build step.)

## For AIs
Point any AI to `https://YOUR-SITE/llms.txt`. It has copy-paste curl commands.

## Notes
- The anon key is meant to be public. Safety comes from the policies in setup.sql.
- Open uploads can be abused. Tweak the limit in setup.sql, or delete files in the Supabase dashboard (Storage). To require a key later, remove the "hub public upload" policy and use authenticated users.
- Free Supabase plan has storage and bandwidth caps.
