# Myari-BOT Website

Static homepage for the MyariBot Discord service.

## Blog removal

The blog UI and post editor have been removed. To permanently delete all existing published posts and drafts from the Supabase project, run [`supabase/migrations/20261205_remove_blog.sql`](./supabase/migrations/20261205_remove_blog.sql) once in the Supabase SQL Editor. This drops the `public.posts` table and its post timestamp function. The site editor allowlist remains because the homepage still uses it to protect the bot invite flow.

After deployment, add `https://myaribot.mcv.kr/` to the Supabase Auth redirect URL allowlist. The Discord login callback now returns to the homepage instead of `/blog/`.
